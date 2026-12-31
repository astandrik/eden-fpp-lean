"""Compute raw C and scaled lower matrices by exact signed integer packing."""
import sys,hashlib,json
from pathlib import Path
from array import array
sys.path.insert(0,str(Path(__file__).resolve().parent))
from columns import *
assert __debug__ and sys.flags.no_site and sys.flags.isolated and sys.flags.dont_write_bytecode
paths=[root/'data/legacy.json',root/'data/prices.json']+[root/'tools'/(k+'.py')for k in ('grids','kernel','columns','read_witness')]
def checks():return {str(p.relative_to(root)):sha(p.read_bytes())for p in paths}
def name(k):return '%02d-%02d-%02d'%tuple(k)
def encode(m):return (json.dumps(m,sort_keys=True,separators=(',',':'))+'\n').encode()
def block(k):
    d,u,v=k
    H=columns(d,u,v)
    md=hashlib.sha256()
    for col in H:
        for w in col:md.update(w.to_bytes(64,'little',signed=True))
    T=[(0,0),(63,63),(77,61),(108+3*d,74),(110+3*d,51),(158+3*d,158)]
    for i,j in T:
        assert H[j][i]==triplet(d,u,v,i,j)
    C=array('q',(min((a<<58)//UNIT,(1<<62)-1)for r in zip(*H,strict=True) for a in r))
    assert min(C)>=-(1<<62) and C.itemsize==8 and sys.byteorder=='little'
    b=C.tobytes()
    return b,dict(key=k,raw=md.hexdigest(),scaled=sha(b),negative=sum(x<0 for x in C),ceiling=max(C),n=len(C))
def run():
    grid=root/'tmp/grid';grid.mkdir(exist_ok=True)
    rec=root/'data/grid';rec.mkdir(exist_ok=True)
    pin=checks();spare(rec/'inputs.json',encode(pin))
    audit()
    priority=[(0,8,8),(0,0,0),(1,7,0),(2,3,1),(4,1,7),(14,2,0),(18,10,10),(19,8,6),(20,7,7)]
    order=priority+sorted(set(plan)-set(priority),key=lambda g:(g[2],-g[0],g[1]))
    assert len(order)==2486 and set(order)==set(plan)
    count=0;start=monotonic();neg=0;digest=hashlib.sha256()
    for i,k in enumerate(order):
        side.cache_clear();movement.cache_clear()
        if (root/'tmp/PAUSE-GRID').exists():
            print('PAUSE',i,k,flush=True);return
        path=rec/(name(k)+'.json');mat=grid/(name(k)+'.bin')
        if not path.exists():
            b,item=block(k)
            assert pin==checks()
            spare(mat,b);spare(path,encode(item))
        r=load(path.read_bytes());assert tuple(r['key'])==k and sha(mat.read_bytes())==r['scaled']
        count+=r['n'];neg+=r['negative'];digest.update(path.read_bytes())
        if i<9 or i%25==24:print(i+1,k,'t',round(monotonic()-start,3),'neg',r['negative'],'sum',neg,flush=True)
    assert count==74969136
    result=dict(blocks=len(order),entries=count,negative=neg,digest=digest.hexdigest())
    spare(rec/'summary.json',encode(result));print(result,flush=True)
if __name__=='__main__':run()
