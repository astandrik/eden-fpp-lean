"""Check the edges in the local declaration graph obtained from the imported proof."""
from pathlib import Path
import collections,sys,json,hashlib,os,subprocess as sp,re
assert __debug__
def sha(f):
    with open(f,'rb')as a:return hashlib.file_digest(a,'sha256').hexdigest()
def load(p):return json.loads(Path(p).read_text())
def graph(p,partial=False):
    bymod={};kind={};edges={}
    with p.open()as f:
        for line in f:
            m,k,n,*deps=line.rstrip('\n').split('\t')
            assert n and m and n not in edges and k in ('thm','def','constructor','inductive','recursor','nat','opaque')
            bymod[n]=m;kind[n]=k;edges[n]=set(deps)
            assert len(edges[n])==len(deps),n
    assert set().union(*edges.values())<=edges.keys()
    def close(names):
        stack=list(names)
        seen=set()
        while stack:
            n=stack.pop()
            if n not in seen:
                seen.add(n)
                stack.extend(edges[n])
        return seen
    def count(s):
        return dict(names=len(s),modules=len({bymod[n]for n in s}),
            edges=sum(len(edges[n])for n in s),kinds=dict(collections.Counter(kind[n]for n in s)))
    def require_all(a,subset):
        missing=set(subset)-a
        assert not missing,sorted(missing)[:10]
    def theorem(x):
        assert kind[x]=='thm',x
    lo=close(['EdenPaper.lower'])
    require_all(lo,['EdenPaper.lower_data','EdenLower.IntScan.checkAll','LatticeNums.upperBases',
                    'LatticeNums.gaps','EdenStencil.equalPairs','EdenReads.evenG','EdenReads.oddF','EdenReads.evenR'])
    if partial:
        uids=[*range(64),820]
        hi=close(['EdenBatch.upper','EdenBatch.Group00','EdenBatch.Group01','Zone820.ready'])
        roots=['EdenPaper.lower','EdenPaper.limit_lower','EdenBatch.upper','EdenBatch.Group00','EdenBatch.Group01','Zone820.ready']
        end=close(roots)
    else:
        uids=list(range(821))
        hi=close(['EdenPaper.upper'])
        require_all(hi,['EdenBatch.AllBlocks']+[f'EdenBatch.Group{k:02d}'for k in range(26)])
        theorem('EdenBatch.AllBlocks')
        roots=['EdenPaper.'+s for s in ('eden_fpp_time_constant_z2','unique_limit','strict','interval','lower_fine')]
        end=close([roots[0]])
        for r in roots[:4]:
            theorem(r)
            require_all(close([r]),hi|lo)
        require_all(end,['EdenPaper.axis_limit','EdenAxis.conv','EdenAxis.ae_weights',
                         'OAI.PlanarFPP.actualSourceTimeConstant_lattice_limits','OAI.PlanarFPP.pathCost',
                         'OAI.PlanarFPP.displacement','OAI.PlanarFPP.Step.edge'])
    require_all(hi,['EdenBatch.accepted','WideGeo.slots','EdenPay.paid_ok','EdenCap.Region.upper',
                    'WideRoute.members','EdenCap.accept'])
    assert not any(bymod[n].startswith(('Zone','Bundle'))for n in lo)
    assert 'EdenPaper.lower_data'not in hi
    blocks=[]
    for i in uids:
        m=f'Zone{i:04d}';ready=f'Zone{i}.ready'
        theorem(ready)
        assert ready in hi and bymod[ready]==m
        for j in range(7 if i==820 else 8):
            pos=i*8+j
            blocks.append(pos)
            val=f'Zone{i}.valid{j}'
            raw=f'Bundle{i:04d}.v{j}'
            gates=[f'_private.{m}.0.Zone{i}.{s}{j}'for s in ('route','prices')]
            for x in [val,*gates]:
                theorem(x)
                assert bymod[x]==m and x in hi
            assert val in edges[ready] and set(gates)<=edges[val]
            assert raw in hi and kind[raw]=='nat'and bymod[raw]==f'Bundle{i:04d}'
            assert all(raw in edges[x] for x in gates)
    assert blocks==(list(range(512))+list(range(6560,6567))if partial else list(range(6567)))
    assert close(roots)==edges.keys()
    return dict(blocks=len(blocks),words=sum(1183 if b==6566 else 2048 for b in blocks),
                lower=count(lo),upper=count(hi),joint=count(end),audit=count(edges),roots=roots)
def walk(proof,here,src):
    sys.path.insert(0,str(proof.resolve()))
    import finish as f
    names=set(f.lower['modules'])|set(f.base)|set(f.load(f.D/'math.json'))
    names.update([f'Zone{i:04d}'for i in range(821)])
    names.update([f'Bundle{i:04d}'for i in range(821)])
    names.update([f'Group{k:02d}'for k in range(26)])
    names.update(['AllBlocks','PaperBounds','PaperAudit'])
    assert len(names)==2131,len(names)
    here.mkdir(exist_ok=True)
    (here/'modules.txt').write_text('\n'.join(sorted(names))+'\n')
    (here/'Inspect.lean').write_bytes(src.read_bytes())
    sp.run([f.q.lean,*f.q.flags,'Inspect.lean'],cwd=here,env=f.q.env,check=True)
    result=graph(here/'paths.tsv')
    (here/'counts.json').write_text(json.dumps(result,sort_keys=True,indent=2)+'\n')
    print('PASS reachable dependencies',result)
if __name__=='__main__':
    walk(Path(sys.argv[1]),Path(sys.argv[2]).resolve(),Path(__file__).parent/'Paths.lean')
