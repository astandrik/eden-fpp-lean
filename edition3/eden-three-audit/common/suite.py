"""Build a common-limit version of the three statements without mixing lower tables."""
from pathlib import Path
import sys,hashlib,json,os,shutil,re,collections
sys.path.insert(0,str(Path(__file__).resolve().parent))
from common import (D,O,G,root,load,save,sha,v2,get,rel,anchor,check,replay,ver,flags,lib)
assert __debug__
E=root('EDEN_FINITE')
Z=root('EDEN_V2')
F=E/'work'
P=load(E/'reference/plan.json');prior=P['prior'];items=P['modules']
V=v2();joint=load(Z/'work/joint/join.json')
N={t['name']:t for t in P['tables']}
links=O/'copies'
links.mkdir(exist_ok=True)
assert links.resolve()==links
dest=O/'suite'
paths=[dest,links,*G,O/'third',*V]
def attach(n,p,h):
    assert sha(p)==h,n
    link=links/rel(n)
    link.parent.mkdir(exist_ok=True,parents=True)
    assert link.parent.resolve()==link.parent
    if not link.is_symlink():link.symlink_to(p)
    assert link.resolve()==p.resolve()
def needed(g,roots):
    todo=list(roots);seen=set()
    while todo:
        n=todo.pop()
        if n not in seen:
            seen.add(n);todo.extend(g[n])
    return seen
def prepare(full):
    anchor(V)
    assert sha(O/'third/ReviewThree.olean')==load(O/'third/ReviewThree.json')['object']
    base=joint['objects'];v2src=Z/'work/joint'
    assert set(base)==set(joint['graph'])and len(base)==2995
    g={n:v['imports']for n,v in prior.items()}|{n:a['deps']for n,a in items.items()}|{n:[]for n in N}
    # The only source replaced in the v2 environment is the proof of early tails.
    g['T2Early']=['T2Numbers']
    roots=['TheoremTwoAudit','TheoremTwoMargins'] if full else ['T2Reduce','ReserveResult']
    reach=needed(g,roots)
    assert 'PaperLower'not in reach
    changed={n for n in prior.keys()&base.keys() if prior[n]['object']!=base[n]['object']}
    critical=changed & reach
    assert critical=={'Stripe','BaseFast','BoundProof'},critical
    dirty={'T2Early'}|critical
    while True:
        new={n for n in reach if dirty.intersection(g[n])}
        if new<=dirty:break
        dirty.update(new)
    # Imported objects with changed semantics must be supplied by v2, not by v1.
    for n in sorted(reach & prior.keys()):
        if n in base:
            assert n not in dirty or n in critical,(n,critical)
            assert sha(get(n,V))==base[n]['object'],n
            if n not in critical:assert base[n]['object']==prior[n]['object'],n
        else:
            assert re.fullmatch(r'Group\d\d|AllBlocks',n),n
            attach(n,F/'imports'/rel(n),prior[n]['object'])
    # Check the objects of both v2 branches, including the entire six-window proof.
    for n in sorted(base.keys()-reach):
        assert sha(get(n,V))==base[n]['object'],n
    for n in sorted(reach&N.keys()):attach(n,F/'objects'/rel(n),N[n]['object'])
    pending=dirty&items.keys()
    expected=load(F/'result.json')['files']if full else {}
    for n in sorted(reach&items.keys()):
        assert sha(E/'source'/(n+'.lean'))==items[n]['source'],n
        if n in dirty:continue
        r=load(F/'receipts'/(n+'.json'))
        assert r['key']['source']==items[n]['source']and r['key']['flags']==flags
        assert set(r['key']['inputs'])==set(g[n])and r['key']['lean']==ver,n
        assert not set(g[n])&dirty,n
        assert sha(F/'reports'/(n+'.log'))==r['log']
        if full:assert r['object']==expected[n],n
        attach(n,F/'objects'/rel(n),r['object'])
    for n in (reach & items.keys()) - dirty:
        for k,h in load(F/'receipts'/(n+'.json'))['key']['inputs'].items():
            assert sha(get(k,paths))==h,(n,k)
    assert all(p.stem not in dirty for p in links.glob('*.olean'))
    print('Verified existing bindings. Rebuild',len(pending),'dependent modules',sorted(pending),flush=True)
    return g,pending


def run(full):
    g,pending=prepare(full)
    done={}
    def one(n):
        if n in done or n not in pending:return
        for d in g[n]:one(d)
        place=D/'peak' if n=='T2Early'else E/'source'
        src=place/(n+'.lean');rec=dest/(n+'.json')
        deps=re.findall(r'^import (\S+)',src.read_text(),re.M)
        if rec.exists():
            r=load(rec)
            assert r['object']==sha(dest/(n+'.olean'))and r['source']==sha(src)
            assert r['imports']=={k:sha(get(k,paths+lib))for k in deps if k.split('.')[0]not in ('Lean','Std','Init')}
            assert r['log']==sha(dest/(n+'.log'))and r['lean']==ver
        else:r=check(n,paths,'suite',False,place)
        done[n]=r
    for n in sorted(pending):one(n)
    assert done.keys()==pending
    if full:
        check('ReviewTwo',paths,'suite')
        check('EdenSuite',paths,'suite')
        replay(['TheoremTwo','ReviewTwo','EdenSuite'],paths,'suite')
    count=sum(len(r['reports'])for r in done.values())
    n='joined.json'if full else'preflight.json'
    save(dest/n,dict(complete=full,common=sha(G[0]/'EdenCommon.olean'),rebuilt=done,reports=count))
    print('PASS',n,len(done),'modules',count,'reports',flush=True)
if __name__=='__main__':
    assert sys.argv[1:]in (['preflight'],['full'])
    run(sys.argv[1]=='full')

