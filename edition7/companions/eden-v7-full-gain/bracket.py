"""Build a small, fully integer outer approximation, centered at the contact vertex."""
import sys
from pathlib import Path as P
here=P(__file__).resolve().parent
sys.path.insert(0,str(here))
from rational import *
baseR=math.ceil(T)+3
center=[round(x)for x in primal(baseR)]
radius=96
I=10**9
def column(j):return [int(i==j)for i in range(n)]
def data():
    gap=dot(p,center)-goal
    orig=[(row,c+s*baseR-dot(row,center))for row,c,s in zip(mat,const,slopes,strict=True)]
    orig.append(([-x for x in p],gap))
    # For each signed coordinate show the interval [-96,96] suffices.
    exact=[]
    for j in range(n):
        e=column(j);a=solve(list(zip(*mat,strict=True)),e)
        for sign in (1,-1):
            c=max([F(0)]+[-sign*t/d for t,d in zip(a,z,strict=True)])
            mult=[sign*x+c*d for x,d in zip(a,z,strict=True)]+[c]
            assert min(mult)>=0
            den=math.lcm(*(t.denominator for t in mult))
            m=[int(x*den)for x in mult]
            # Trim the multipliers, keeping known absolute bounds to cover the residual.
            k=10**(len(str(max(abs(x) for r in mat for x in r)))+26)
            proj=[round(x*k)for x in mult]
            errs=[k*sign*e[i]-sum(x*r[i]for x,(r,b)in zip(proj,orig,strict=True))for i in range(n)]
            out=sum(x*b for x,(_,b)in zip(proj,orig,strict=True))+sum(abs(d)*(baseR+abs(u))for d,u in zip(errs,center,strict=True))
            assert out//k<=radius
            exact.append(dict(v=sign*(j+1),a=proj,D=k,upper=out//k))
    coarse=[]
    for v,b in orig:
        if max(map(abs,v))<=10:coarse.append((v,b));continue
        s=max(map(abs,v))
        r=[round(F(x*I,s))for x in v]
        hi=(b*I+radius*sum(abs(x*I-y*s)for x,y in zip(v,r,strict=True)))//s
        coarse.append((r,hi))
    # Gain is integral. Its rational upper bound is smaller than goal+1.
    assert b0+b1*baseR < goal+1
    coarse.append((list(p),-gap))
    return orig,exact,coarse
if __name__=='__main__':
    a,s,g=data()
    print(center)
    print([x['upper'] for x in s])
    print(g[-2:])
    h=dict(target=goal,R=baseR,center=center,width=radius,input=a,anchor=s,coarse=g,unit=I)
    text=json.dumps(h,separators=(',',':'),sort_keys=True)+'\n'
    dest=folder/'bracket.json'
    if dest.exists():assert dest.read_text()==text
    else:
        with dest.open('x')as f:f.write(text)

