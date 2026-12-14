"""Validate each object against the concrete release build's own receipt.
Cross-check numerical inputs and source hashes against the archived v1 results.
All reads of the original project are non-mutating."""
from build import *
import collections
K=Path(os.environ['EDEN_KIT']).resolve()
def file_hash(p):
    with p.open('rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()
def load(p):return json.loads(p.read_text())
def dump(p,value):
    txt=json.dumps(value,ensure_ascii=False,sort_keys=True,indent=2)+'\n'
    p.write_text(txt)
def closure(graph,roots):
    stack=list(roots);seen=set()
    while stack:
        x=stack.pop()
        if x not in seen:
            seen.add(x);stack.extend(graph[x])
    return seen
def here(m,suffix='.olean'):
    p=Path(*m.split('.')).with_suffix(suffix)
    found=[t/p for t in local if (t/p).is_file()]
    assert len(found)==1 or (m=='WideOps'and len(found)==2 and file_hash(found[0])==file_hash(found[1])),(m,found)
    assert found[0].resolve()==found[0],m
    return found[0]
def imports(text):
    return [s for s in re.findall(r'^(?:(?:public|meta) )*import\s+(\S+)',text,re.M)
            if s.split('.')[0] not in ('Lean','Std','Init','Mathlib','Batteries','Qq','Aesop')]
def original():
    ver=load(LOW/'audit/index.json')['lean']
    idx=load(LOW/'audit/index.json')['modules']
    base=load(A/'base.json')
    math=load(A/'math.json')
    g=load(A/'imports.json')
    assert g==load(K/'results/imports.json') and len(g)==2131
    assert len(idx)==357 and len(base)==70 and len(math)==34
    assert set(idx)&set(base)=={'WideOps'}
    rawsectors=W/'core/sectors'
    refs=closure(g,['BatchProof',*[f'Zone{i:04d}'for i in range(821)]])
    assert len(refs)==1803
    assert not {'PaperLower','PaperBounds','AllBlocks'}&refs
    meta={};amount=0;counts=collections.Counter()
    for m in sorted(refs):
        obj=here(m)
        zone=bool(re.fullmatch(r'Zone\d{4}',m))
        pack=bool(re.fullmatch(r'Bundle\d{4}',m))
        low=m in idx and m not in base
        path=(rawsectors if pack else LOW/'audit'if low else A/'receipts')/(m+'.json')
        meta[m]={'record':sha(path)}
    for m in sorted(refs):
        obj=here(m)
        assert not obj.is_relative_to(D),m
        zone=bool(re.fullmatch(r'Zone\d{4}',m))
        pack=bool(re.fullmatch(r'Bundle\d{4}',m))
        low=m in idx and m not in base
        path=(rawsectors if pack else LOW/'audit'if low else A/'receipts')/(m+'.json')
        r=load(path)
        key=meta[m]['record']
        assert key==sha(path),m
        digest=file_hash(obj)
        assert digest==r['output'if pack else 'object'],m
        amount+=obj.stat().st_size
        meta[m].update(object=digest,bytes=obj.stat().st_size,imports=g[m])
        if m in base or m in math:assert key==(base|math)[m],m
        if pack:
            uid=int(m[6:])
            ref=load(K/'results/bundles'/path.name)
            assert m==r['module'] and ref['pages']==r['pages'] and r['raw_sha256']==ref['raw_sha256'],m
            assert [v['id']for v in r['pages']]==list(range(uid*8,min(6567,uid*8+8)))
            assert not g[m]
            for f in ('MakeNumbers.lean','route.cpp','cert.sha256'):
                assert r['inputs']['tool'][f]==sha(K/'code'/f),m
            meta[m]['raw']=r['raw_sha256']
            counts['bundle']+=1
        elif 'literal'in r:
            ref=load(K/'results/receipts'/path.name)['literal']
            assert r['literal']['object']==digest and not g[m]
            if m.startswith('Global'):
                assert r['literal']['sha256']==ref['sha256']
            else:assert r['literal']['stamp']==ref['stamp']
            counts['otherData']+=1
        else:
            assert r['key']['lean']==ver,m
            tr=(LOW/'audit'if low else A/'traces')/(m+'.log')
            assert r['log']==sha(tr),m
            assert not any(token in tr.read_text() for token in ('error:', 'sorryAx','ofReduceBool','declaration uses')),m
            src=obj.with_suffix('.lean')
            if low:
                assert idx[m]==key,m
                rec=r['key']
                assert set(rec['inputs']['deps'])==set(g[m]),m
                assert rec['imports']=={d:idx[d] for d in g[m]},m
                assert rec['pins']==sha(LOW/'source/lake-manifest.json')
                assert rec['inputs']==load(K/'eden-lower-kernel/audit'/path.name)['key']['inputs'],m
                if src.is_file():assert sha(src)==rec['inputs']['source'],m
                else:assert 'number'in rec['inputs'] and not g[m],m
                counts['lower']+=1
            else:
                assert r['key']['flags']==cmd[1:],m
                assert r['key']['source']==sha(src)==sha(K/'source'/src.parent.name/src.name),m
                if zone:
                    data='Bundle'+m[4:]
                    assert r['key']['incoming']==dict(baseline=sha(A/'base.json'),data=meta[data]['record']),m
                    assert r['reports']==[f'Zone{int(m[4:])}.ready'],m
                    assert data in g[m]
                    counts['zone']+=1
                else:
                    assert r['key']['incoming']=={d:meta[d]['record']for d in g[m]},m
                    counts['otherLean']+=1
            if src.is_file():
                assert set(imports(src.read_text()))==set(g[m]),m
                meta[m]['source']=sha(src)
        if sum(counts.values())%250==0:print('checked',sum(counts.values()),'prior objects',flush=True)
    assert counts['bundle']==counts['zone']==821
    assert sum(counts.values())==len(refs)
    dump(D/'prior-upper.json',dict(lean=ver,pins=sha(pins),bytes=amount,counts=counts,objects=meta))
    print('PASS prior object bindings',amount,'bytes',dict(counts),flush=True)
def public_manifest():
    listing=K/'SHA256SUMS'
    assert sha(listing)=='0612c72dff3c96c6536e502b46746eecb1c75ffb67e17734573f113c11377a59'
    files=set()
    for line in listing.read_text().splitlines():
        h,s=line.split('  ',1);p=K/s
        assert p.is_relative_to(K) and p.resolve()==p and s not in files
        assert file_hash(p)==h,s
        files.add(s)
    assert len(files)==4779
    print('PASS 4779 public v1 files',flush=True)
