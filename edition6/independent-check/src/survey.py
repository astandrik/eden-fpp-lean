"""Recompute and bind scaled contact projections. Test an auxiliary no-bond variant.
The variant can have failures; it does not replace the main sign verification."""
from pathlib import Path
import sys,itertools,zlib
sys.path.insert(0,str(Path(__file__).resolve().parent))
from verify import *
def direct(d,u,v):
    assert 0<=d<=2
    l=maskmatrix(d,u,v);r=maskmatrix(-d,v,u)
    A=[jex(i//3-21,i%3,d)for i in range(159+3*d)]
    B0=[jex(j//3-21,j%3,0)for j in range(159)]
    G=[[sum((l[i][k]+r[k][i])*a[i]for i in range(9))for k in range(9)]for a in A]
    f=(B*D)**2//4
    return [[f*sum(t*s for t,s in zip(row,b))for row in G]for b in B0]
def trial(case,H):
    d,u,v=case
    Q=[[min((i<<61)//UNIT,one)for i in cc] for cc in H]
    C=ints(x for row in zip(*Q)for x in row)
    meta=load((root/'data/full'/filename(case)).read_bytes())
    assert meta['C61']==sha(C.tobytes())
    if d>2:
        E=Q;A=C
    else:
        diff=direct(d,u,v)
        H=[[x-y for x,y in zip(f,g)] for f,g in zip(H,diff)]
        E=[[min((i<<61)//UNIT,one)for i in cc] for cc in H]
        A=ints(x for row in zip(*E)for x in row)
    n=159+3*d
    V,T,first,low=new(4140*159),new(4140*159),new(159),new(159)
    sub=ints(x for col in E for x in col[48:138])
    price(159,*map(addr,(dataL(),emptyQ,emptyB,sub,V,T,low,first)))
    assert not any(T)
    flags=new(12);out=new(4*20000)
    zero_t3=new(n*4140)
    views=tuple(map(addr,(shapes(),A,T,zero_t3,first,flags,out)))
    fcheck(d,*views,3)
    assert not any(zero_t3)
    keys=list(zip(*[iter(out[:4*flags[4]])]*4))
    worst=None
    if keys:
        for h,l,k,r in keys[:300]:
            x=coord(d,h,l);y=coord(0,k,r)
            val=sum(t*sum(w*H[j][i]for i,w in x.items())for j,t in y.items())
            if worst is None or val<worst[0]:worst=(val,[h,l,k,r],val/(UNIT*M*M))
    return C.tobytes(),A.tobytes(),dict(case=case,first=list(flags[:8]),bad=worst,
              original=meta['C61'],adjusted=sha(A.tobytes()))
emptyQ=new(4140*18);emptyB=new(5*219*18)
def name(k):return filename(k)[:-5]
def run():
    target=root/'tmp/grid'
    folder=root/'data/survey'
    target.mkdir(exist_ok=True);folder.mkdir(exist_ok=True)
    rec=[load(t.read_bytes())for t in (root/'data/full').glob('??-??-??.json')]
    assert len(rec)==2486
    rec.sort(key=lambda r:(-r['counts'][2],r['key']))
    start=monotonic()
    for idx,row in enumerate(rec,1):
        if (root/'tmp/pause-survey').exists():print('PAUSE');return
        key=tuple(row['key'])
        file=folder/filename(key);blob=target/(name(key)+'.bin')
        if file.exists():
            data=load(file.read_bytes());assert sha(blob.read_bytes())==data['original'];continue
        movement.cache_clear();side.cache_clear()
        C,A,data=trial(key,columns(*key))
        spare(blob,C)
        if key[0]<=2:spare(target/(name(key)+'.no'),A)
        spare(file,encode_json(data))
        if idx%25==1 or data['bad'] or data['first'][5] or data['first'][7]:
            print(idx,key,int(monotonic()-start),data['first'],str(data['bad'])[-72:],flush=True)
    print('survey complete',round(monotonic()-start,2))
if __name__=='__main__':run()
