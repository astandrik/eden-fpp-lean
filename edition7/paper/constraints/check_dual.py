"""Exact linear certificate for all twelve variables without a radius.
The twelve inequalities need not suffice for the complete comparison."""
from pathlib import Path as P
import json,sys,hashlib,math,re
from fractions import Fraction as F
assert __debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode
here=P(__file__).resolve().parent
def get(f):return json.loads((here/f).read_bytes())
def key(f):return hashlib.sha256((here/f).read_bytes()).hexdigest()
def save(n,x):
    s=json.dumps(x,separators=(',',':'),sort_keys=True)+'\n';f=here/n
    if not f.exists():
        with f.open('x')as out:out.write(s)
    assert f.read_text()==s
def dot(a,b):return sum(i*j for i,j in zip(a,b,strict=True))
def solve(mat,b):
    """Solve one twelve-by-twelve system exactly and check the original equations."""
    n=len(b);assert len(mat)==n==12
    a=[list(map(F,x))+[F(y)]for x,y in zip(mat,b,strict=True)]
    for i in range(n):
        k=next(j for j in range(i,n)if a[j][i])
        a[i],a[k]=a[k],a[i]
        v=a[i][i];a[i]=[t/v for t in a[i]]
        for k in range(n):
            if i!=k and a[k][i]:
                v=a[k][i];a[k]=[t-v*s for t,s in zip(a[k],a[i],strict=True)]
    z=[r[-1]for r in a]
    assert [dot(r,z)for r in mat]==b
    return z
def bounds(rows,w):
    matrix=[[-t for t in r['r']]for r in rows];b=[r['a']for r in rows]
    z=solve(list(zip(*matrix,strict=True)),w)
    assert min(z)>0
    point=solve(matrix,b)
    assert dot(w,point)==dot(z,b)
    d=math.lcm(*(v.denominator for v in z))
    scale=[int(i*d) for i in z]
    assert min(scale)>0 and math.gcd(d,*scale)==1
    offset=dot(scale,b)
    assert [dot(scale,col)for col in zip(*matrix,strict=True)]==[d*t for t in w]
    assert F(offset,d)==dot(w,point)
    return dict(den=d,multipliers=scale,offset=offset,max_gain=offset//d,continuous=list(map(str,point)))
def calc():
    q=get('conditions.json');assert key('conditions.json')=='31cf5189684adc91533ccb22da56ffe159b3ed020052c66bd00e3e6ede21e34a'
    w=q['objective'];assert w==[1,2,3,4,5,6,7,8,1,2,3,4]
    base=q['constant'];assert base==244709030338783178
    row=q['constraints'];assert len(row)==12
    one=bounds(row,w)
    assert one['max_gain']==81601359391
    value=base+one['max_gain']
    assert value==244709111940142569
    S=10**17;pay=F(S,value);now=F(S,244709083731903178)
    assert F(40864845288,10**11)<pay<now and now-pay<F(4711,10**11)
    # Same seven rows used in the minimum-radius certificate, plus the eighth at (6,2,7).
    prev=get('seven.json')['rows']
    assert key('seven.json')=='ddaf3f9d0476199993460dd72f654be0660ab0e53ff6ef8426df53850c46016e'
    extra,=[r for r in row if r['addr'][:3]==[6,2,7]]
    assert len({tuple(r['addr'])for r in row+prev})==15
    out={'free':one}
    for b,k in [(1035000000000,53463793713),(1033631834952,53461001019)]:
        box=[dict(a=b,r=[-int(i==j) for i in range(12)])for j in range(8,12)]
        sol=bounds(prev+box+[extra],w)
        assert sol['max_gain']==k
        assert max(map(lambda x:abs(F(x)),sol['continuous']))<=b
        sol['multipliers'].insert(7,0)
        out[str(b)]=sol
    assert now-F(S,base+53463793713)<F(119,10**12)
    print('dual unrestricted',value,'fraction',pay,'next',float(now-pay))
    print('bounded',[(b,z['max_gain'])for b,z in out.items()])
    return out
if __name__=='__main__':save('dual.json',calc())
