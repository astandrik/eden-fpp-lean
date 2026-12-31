"""Reconstruct affine forms in any of the twelve current coordinates.
A finite list of necessary conditions can obstruct a direction. It cannot
certify a proposal on all other masks, slides and pairs."""
import sys,math,json,functools
from pathlib import Path
from fractions import Fraction as Q
assert __debug__ and sys.flags.no_site and sys.flags.isolated and sys.flags.dont_write_bytecode
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here))
import derive as D
k=D.k
old=tuple(k.g['rim_pp']);standard=tuple((*D.base,*old))
objective=(1,2,3,4,5,6,7,8,1,2,3,4)
def dot(a,b):return sum((v*w for v,w in zip(a,b,strict=True)),0)
assert dot(objective,standard)==244709030338783178
def set_at(coeff):
    assert len(coeff)==12
    k.q['shifts']=list(coeff[:8])
    k.g['rim_pp']=list(coeff[8:])
    k.side.cache_clear();k.terms.cache_clear()
@functools.lru_cache(None)
def legs(u,i):
    x=[0]*12;x[i]=1
    set_at(x)
    return {(a,b):c*k.D for (a,b),c in k.comm(u).items()}if i<8 else k.rimpp(u)
def problem(rec):
    g,l,r=tuple(rec[:3]),tuple(rec[3:5]),tuple(rec[5:])
    d,u,v=g
    permission=D.permission(g,l,r)
    left=D.features(u,D.weights(l,159+3*d))
    right=D.features(v,D.weights(r,159))
    def fold(coeff,p,q,lag):
        return sum(val*p(i)[0]*q(j-3*lag)[2]for (i,j),val in coeff.items())
    def basic(i):return fold(legs(u,i),left,right,d)+fold(legs(v,i),right,left,-d)
    slopes=[basic(i)for i in range(12)]
    def half(u,v,h,p,q):
        _,a,b,c=k.terms(u)
        rest=sum(val*p(i)[m]*q(j-3*h)[n]for terms,m,n in ((a,1,3),(b,1,2),(c,0,3))
                   for (i,j),val in terms.items())
        return fold(k.side(u,v,h),p,q,h)+rest
    def contact(vec):
        set_at(vec)
        return half(u,v,d,left,right)+half(v,u,-d,right,left)
    c=contact(standard)
    assert c>0
    for vec in [(0,)*12,(1,-2,3,-8,20,-32,70,-124,23,-71,65,12)]:
        assert contact(vec)-c==dot(slopes,[x-y for x,y in zip(vec,standard,strict=True)])
    scale=math.gcd(c,*slopes)
    return dict(addr=rec,label=permission,scale=scale,a=c//scale,r=[v//scale for v in slopes])
def simplex(planes,indices):
    """Exact, feasible-origin simplex with Bland pivoting and an explicit dual or ray."""
    dims=len(indices);m=len(planes)
    co=[objective[i]for i in indices]
    c=list(map(Q,co+[-v for v in co]+[0]*m))
    switch=[2*dims+j for j in range(m)]
    rows=[]
    for j,p in enumerate(planes):
        a=[-p['r'][i]for i in indices]
        rows.append(list(map(Q,a+[-v for v in a]+[int(t==j)for t in range(m)]+[p['a']])))
    gain=Q(0);n=0
    lhs=lambda v: [dot([p['r'][i]for i in indices],v)for p in planes]
    def source(y):return [y[i]-y[i+dims]for i in range(dims)]
    def coordinate(d):
        result=[Q(0)]*len(c)
        for t,a in zip(switch,d,strict=True):result[t]=a
        return result
    while True:
        n+=1;assert n<300
        assert min(r[-1]for r in rows)>=0
        t=next((j for j,z in enumerate(c)if z>0),None)
        if t is None:
            primal=source(coordinate([a[-1]for a in rows]))
            dual=[-v for v in c[2*dims:]]
            assert all(x+p['a']>=0 for x,p in zip(lhs(primal),planes,strict=True))
            assert min(dual)>=0
            assert [dot(dual,[-v['r'][j]for v in planes])for j in indices]==co
            assert gain==dot([p['a']for p in planes],dual)==dot(co,primal)
            return dict(steps=n,variables=[i+1 for i in indices],value=str(gain),floor=math.floor(gain),
                arg=list(map(str,primal)),dual={j:str(d)for j,d in enumerate(dual)if d})
        options=[(v[-1]/v[t],j,k) for k,(j,v)in enumerate(zip(switch,rows,strict=True))if v[t]>0]
        if not options:
            a=coordinate([-row[t]for row in rows]);a[t]=1
            ray=source(a)
            assert min(lhs(ray))>=0 and dot(co,ray)>0
            return dict(steps=n,variables=[i+1 for i in indices],unbounded=list(map(str,ray)))
        _,_,i=min(options)
        switch[i]=t;pivot=rows[i][t]
        row=[y/pivot for y in rows[i]];rows[i]=row
        for j,v in enumerate(rows):
            if j==i or not v[t]:continue
            rows[j]=[x-v[t]*y for x,y in zip(v,row,strict=True)]
        gain+=c[t]*row[-1]
        c=[x-c[t]*y for x,y in zip(c,row[:-1],strict=True)]
if __name__=='__main__':
    candidates=json.loads((here/'more.json').read_bytes())
    assert len(candidates)==len(set(map(tuple,candidates)))==23
    fields=[problem(v)for v in candidates]
    selected=[(0,1,3),(0,1),(0,1,2,3),*(tuple(sorted([0,1,3,i]))for i in range(4,12)),
            tuple(range(5)),tuple(range(6)),tuple(range(7)),tuple(range(8)),tuple(range(12))]
    results=[simplex(fields,ix)for ix in selected]
    print(json.dumps(dict(cases=fields,lp=results),sort_keys=True,indent=1))
