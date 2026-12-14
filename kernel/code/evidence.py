"""Verify the stored receipts offline or tie them to the concrete replay objects.
The offline mode is an audit of evidence and does not run the Lean kernel.
"""
from pathlib import Path
import collections,json,hashlib,sys,re,os,subprocess as sp
assert __debug__
K=Path(__file__).parent.resolve().parent
sys.path.insert(0,str(K/'code'))
from table_io import sha,decode,WIDTHS
from declarations import graph
from collections import Counter
def load(p):return json.loads(Path(p).read_text())
def imports(s):
    return [n for n in re.findall(r'^(?:(?:public|meta) )*import\s+(\S+)',s,re.M)
            if n.split('.')[0] not in ('Init','Lean','Std','Mathlib','Qq','Batteries','Aesop')]
def full_hashes():
    paths=set()
    for line in (K/'SHA256SUMS').read_text().splitlines():
        h,s=line.split('  ',1);p=K/s
        assert p.is_file()and p.resolve()==p and p.is_relative_to(K)
        assert s not in paths and sha(p)==h,s
        paths.add(s)
    present={p.relative_to(K).as_posix() for p in K.rglob('*')if p.is_file()and p!=K/'SHA256SUMS'
             and p.relative_to(K).parts[0]!='work'and not p.is_relative_to(K/'eden-lower-kernel/work')}
    assert present==paths,sorted(present^paths)[:3]
    print('PASS',len(paths),'files, SHA256',flush=True)
def auth(r,m,src,log,ver):
    text=src.read_text()
    assert r['key']['lean']==ver and r['key']['source']==sha(src) and r['log']==sha(log),m
    assert r['key']['flags']==['-j1','-DElab.async=false','-DautoImplicit=false','-DrelaxedAutoImplicit=false']
    assert not re.search(r'^\s*(axiom|admit|sorry|unsafe|run_tac)\b|\bnative_decide\b|\bofReduceBool\b',text,re.M),m
    s=log.read_text()
    assert not any(t in s for t in ('error:', 'sorryAx','ofReduceBool','declaration uses')),m
    requests=re.findall(r'^#print axioms (\S+)',text,re.M)
    found=[]
    for l in s.splitlines():
        if l.startswith("'")and 'axioms'in l:
            mt=re.fullmatch(r"'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])",l)
            assert mt,l
            assert not mt[2]or set(mt[2].split(', '))<={'Classical.choice','Quot.sound','propext'},l
            found.append(mt[1])
    assert found==r['reports'] and Counter(found)==Counter(requests),(m,requests,found)
def check(P=None,lower=None,ids=None,joins=True,depcheck=True):
    live=P is not None
    ids=list(range(821)) if ids is None else list(ids)
    assert len(set(ids))==len(ids)and all(0<=i<=820 for i in ids)
    if joins:assert ids==list(range(821))
    if live:
        P=P.resolve()
        os.environ['EDEN_LOWER']=str(lower.resolve())
        sys.path.insert(0,str(P))
        import finish as f
        L=lower.resolve()
        C=P.parent/'core'
        bun=C/'sectors'
    else:
        L=K/'eden-lower-kernel'
        P=K/'results'
        bun=P/'bundles'
    idx=load(L/'audit/index.json')
    lower=idx['modules']
    ver=idx['lean']
    assert 'version 4.33.1,'in ver and len(lower)==357
    if live:assert ver==f.q.version
    rec=P/'receipts';logs=P/'traces'
    src=K/'source'
    b=load(P/'base.json')
    assert len(b)==70 and set(b)&set(lower)=={'WideOps'}
    math=load(P/'math.json')if joins else {}
    if joins:assert len(math)==34
    versions=dict(lower)
    for file in [b,math]:
        for m,h in file.items():
            assert sha(rec/(m+'.json'))==h,m
            versions[m]=h
    assert sha(L/'source/WideOps.lean')==sha(src/'common/WideOps.lean')
    assert load(rec/'WideOps.json')['object']==load(L/'audit/WideOps.json')['object']
    names=[];groups=Counter();blocks=[];tiles=[];objects=set();dag={}
    def one(m,where,dir,entry=None):
        j=rec/(m+'.json')
        r=load(j)
        versions[m]=sha(j)
        objects.add(m)
        if live:
            assert r['object']==sha(f.path(m)),m
        if 'literal' in r:
            assert m in b and re.fullmatch(r'Global\d+|UTileRaw\d+',m)
            x=r['literal']; assert r['object']==x['object']
            ref=load(K/'results/receipts'/(m+'.json'))['literal']
            if m.startswith('Global'):
                assert x['sha256']==ref['sha256'] and x['generator']==sha(K/'code/MakeNumbers.lean')
            else:
                assert x['stamp']==ref['stamp']and x['stamp']['generator']==sha(K/'code/MakeNumbers.lean')
            groups['literals']+=1
            dag[m]=[]
            return
        path=src/where/(m+'.lean')
        auth(r,m,path,logs/(m+'.log'),ver)
        names.extend(r['reports'])
        t=path.read_text();deps=imports(t)
        if live:
            assert sha(path)==sha(P/dir/path.name),m
            if depcheck:f.depcheck(P/dir,m,deps)
        if entry is None:
            incoming={s:versions[s] for s in deps}
        else:incoming=entry
        assert r['key']['incoming']==incoming,m
        dag[m]=deps
        groups[dir]+=1
        if m.startswith('UTilePack'):
            tile_ids=list(map(int,re.findall(r'^noncomputable def t(\d+) : WideRoute.Tile',t,re.M)))
            assert len(tile_ids)==t.count('by decide +kernel')
            tiles.extend(tile_ids)
    for m in b:one(m,'common','common')
    assert sorted(tiles)==list(range(6567)) and groups['literals']==30
    for m in math:one(m,'math','math')
    for i in ids:
        a=f'Bundle{i:04d}';m=f'Zone{i:04d}'
        j=bun/(a+'.json');x=load(j)
        assert x['module']==a and x['inputs']['tool']['route.cpp']==sha(K/'code/route.cpp')
        assert x['inputs']['tool']['MakeNumbers.lean']==sha(K/'code/MakeNumbers.lean')
        assert x['inputs']['tool']['cert.sha256']==sha(K/'code/cert.sha256')
        if live:
            assert x['output']==sha(f.path(a)),a
            saved=load(K/'results/bundles'/j.name)
            assert x['raw_sha256']==saved['raw_sha256'] and x['pages']==saved['pages']
        dag[a]=[]
        start=8*i;end=min(6567,start+8)
        assert [p['id']for p in x['pages']]==list(range(start,end))
        text=(src/'checked'/(m+'.lean')).read_text()
        assert 'import '+a+'\n' in text and f'theorem ready : Covered {start} {end} :='in text
        assert text.count('by decide +kernel')==2*(end-start)
        for k in range(start,end):
            v=k-start
            assert f'valid{v} : Certified {k} :='in text
            assert f'prices{v} : EdenCap.accept {1183 if k==6566 else 2048} (block {k})'in text
            assert f'route{v} : checked refs{v} {a}.v{v} ' in text
        blocks.extend(range(start,end))
        one(m,'checked','checked',{'baseline':sha(P/'base.json'),'data':sha(j)})
        assert load(rec/(m+'.json'))['reports']==[f'Zone{i}.ready']
    if joins:
        for i in range(26):one(f'Group{i:02d}','joins','math')
        one('AllBlocks','joins','math')
        for m in ('PaperBounds','PaperAudit'):one(m,'','math')
        final=(logs/'PaperAudit.log').read_text()
        assert final==(K/'results/traces/PaperAudit.log').read_text()
        assert 'EdenBatch.AllBlocks : EdenBatch.Covered 0 6567'in final
        assert '3843339737 / 10000000000 ≤ actualSourceTimeConstant (latticeEmbed (1, 0))'in final
        assert 'EdenPaper.upper : actualSourceTimeConstant (latticeEmbed (1, 0)) ≤ 434953314 / 1000000000'in final
        assert all(t in final for t in ('EdenPaper.interval :','EdenPaper.eden_fpp_time_constant_z2 :','EdenPaper.unique_limit :','sInf','expMeasure 1','Measure.infinitePi','Tendsto','displacement','pathCost'))
        assert 'EdenPaper.eden_fpp_time_constant_z2 ('not in final
        assert final.count('depends on axioms:')==9
        assert blocks==list(range(6567))
        assert set(dag).union(lower) and len(set(dag).union(lower))==2131
        assert objects=={n.stem for n in rec.glob('*.json')}
        assert {n.stem for n in bun.glob('Bundle*.json')}=={f'Bundle{i:04d}'for i in ids}
        assert len(dag)==1775
        closure=load(L/'closure.json')['modules']
        for m,data in closure.items():
            if m in dag:assert dag[m]==data['deps']
            else:dag[m]=data['deps']
        seen=set();stack=['PaperAudit','LowerAudit']
        while stack:
            name=stack.pop()
            if name in seen:continue
            seen.add(name)
            stack.extend(dag[name])
        assert seen==set(dag),sorted(set(dag)-seen)[:10]
        if live:
            (P/'imports.json').write_text(json.dumps(dag,sort_keys=True,indent=2)+'\n')
        else:assert dag==load(P/'imports.json')
    result=dict(batches=len(ids),blocks=len(blocks),words=sum(1183 if k==6566 else 2048 for k in blocks),
                upper_reports=len(names),counts=dict(groups),includes_final=joins)
    print('PASS receipts and coverage',result,flush=True)
    return result
def saved():
    full_hashes()
    sp.run([sys.executable,'-I','-B','audit.py'],cwd=K/'eden-lower-kernel',check=True)
    check()
    for k in WIDTHS:decode(K/'inputs',None,k)
    stats=graph(K/'results/paths.tsv')
    assert stats==load(K/'results/counts.json')
    print('PASS dependency graph and original data. Offline audit only.',flush=True)
if __name__=='__main__':saved()
