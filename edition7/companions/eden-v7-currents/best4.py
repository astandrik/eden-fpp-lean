"""Test attainability at the floor of the best four-variable dual bound.
The finite set of planes is not a complete physical certificate."""
import sys,json,math,itertools
from fractions import Fraction as Q
from pathlib import Path as P
assert __debug__ and sys.flags.no_site and sys.flags.isolated and sys.flags.dont_write_bytecode
directory=P(__file__).resolve().parent
raw=json.loads((directory/'extended.json').read_bytes())
r=raw['cases'];scores=raw['lp'][2:11]
assert len(scores)==9 and all('floor' in t for t in scores)
assert set(t for row in scores for t in row['variables']if t not in (1,2,4))==set(range(1,13))-{1,2,4}
best=max(scores,key=lambda z:z['floor'])
score=best['floor']
assert best['variables']==[1,2,4,8]and score==50223535814
def solve(A,b):
    p=[[Q(z)for z in row]+[Q(t)]for row,t in zip(A,b,strict=True)]
    n=len(p)
    for j in range(n):
        i=next(i for i in range(j,n)if p[i][j])
        p[i],p[j]=p[j],p[i]
        p[j]=[t/p[j][j]for t in p[j]]
        for i in range(n):
            if i!=j:p[i]=[x-p[i][j]*y for x,y in zip(p[i],p[j],strict=True)]
    x=[l[-1]for l in p]
    assert [sum(k*t for k,t in zip(l,x,strict=True))for l in A]==b
    return x
def bounds():
    active=[r[int(j)] for j in best['dual']]
    A=[[-s['r'][k-1]for k in best['variables']]for s in active]
    B=[s['a']for s in active]
    V=[]
    for i,rho in enumerate(best['dual'].values()):
        b=B[:];b[i]-=(Q(best['value'])-score)/Q(rho)
        V.append(solve(A,b))
    return [(math.ceil(min(row)),math.floor(max(row)))for row in zip(*V,strict=True)]
def exact():
    h=bounds()
    tests=[]
    for e in r:
        b,c,d,f=[e['r'][i-1] for i in best['variables']]
        tests.append((e['a']+b*score,c-2*b,d-4*b,f-8*b))
    pts=[];visited=0
    for z,t in itertools.product(*(range(a,b+1)for a,b in h[2:])):
        visited+=1
        L,U=h[1]
        for a,b,c,d in tests:
            g=a+c*z+d*t
            if b<0:U=min(U,g//(-b))
            elif b>0:L=max(L,-(g//b))
            elif g<0:L,U=1,0
            if L>U:break
        for y in range(L,U+1):
            x=score-2*y-4*z-8*t
            assert h[0][0]<=x<=h[0][1]
            point=x,y,z,t
            gaps=[Q(s['a']+sum(s['r'][i-1]*v for i,v in zip(best['variables'],point,strict=True)),s['a'])for s in r]
            assert min(gaps)>=0
            pts.append((min(gaps),point))
    result=dict(variables=best['variables'],ceiling=score,rows=len(r),attainers=len(pts),box=h,inspected_pairs=visited)
    if pts:
        v,x=max(pts);result.update(point=x,minimal_relative_margin=str(v))
    return result
if __name__=='__main__':print(json.dumps(exact(),sort_keys=True,indent=1))
