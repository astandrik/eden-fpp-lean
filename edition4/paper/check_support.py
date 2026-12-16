"""Verify the effective supports and root counts of Section 8.2.
The submitted program computes two faces separately. Here no translated face
is formed. A basis vector runs through the product K_i P K_0 and its bracket.
"""
from pathlib import Path
import sys,ast,hashlib
from fractions import Fraction as F
from collections import defaultdict
from importlib.util import spec_from_file_location,module_from_spec
assert __debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode
r=Path(__file__).resolve().parent
prog=r/'external/run.py'
data=prog.read_bytes()
assert hashlib.sha256(data).hexdigest()=='d085ea88c55292255bb814fb5df53736e5728608cc93f72439ed57538b0e80e2'
w,=[ast.literal_eval(q.value) for q in ast.parse(data).body if isinstance(q,ast.Assign) and any(isinstance(x,ast.Name) and x.id=='WITNESS' for x in q.targets)]
D=w['D']
def clean(x):
    return {k:i for k,i in x.items()if i}
def combine(*terms):
    y=defaultdict(int)
    for z,v in terms:
        for k,i in v.items():y[k]+=z*i
    return clean(y)
pterms=[[(i-3*k,m[i][j])for k,m in enumerate(w['P'],-9) for i in range(3)if m[i][j]]for j in range(3)]
def P(x):
    y=defaultdict(int)
    for i,u in x.items():
        a,b=divmod(i,3)
        for k,v in pterms[b]:y[3*a+k]+=u*v
    return clean(y)
def K(h,x):
    low=3*(h-2)
    y={k:D*u for k,u in x.items()if k>=low+18 and not k%3}
    vals=[(k-low,u)for k,u in x.items()if low<=k<low+18]
    if vals:
        for i,row in enumerate(w['K']):
            z=sum(row[k]*v for k,v in vals)
            if z:y[low+i]=z
    return y
def skew(h,name,x):
    y=defaultdict(int)
    for i,j,c in w[name]:
        y[i+3*h]+=c*x.get(j+3*h,0)
        y[j+3*h]-=c*x.get(i+3*h,0)
    return clean(y)
def U(x):
    y=defaultdict(int)
    for n,z in x.items():
        for step,c in enumerate(w['c'],1):
            y[n-3*step]+=z*c
            y[n+3*step]-=z*c
    return clean(y)
def all_columns(basis,maxgap):
    v={basis:1}
    a=P(v);b=K(0,a);t=P(b)
    second=combine((D,P(combine((2,b),(-2,K(1,a)),(-4,skew(0,'Y',a))))),(-4*D**3,skew(0,'Z',v)))
    # Apply P[U,K_i P K_0]P as a single commutator. In the second
    # product U acts before K_0. The other term is formed below.
    inside=combine((1,P(K(0,U(a)))),(1,second))
    prevK=K(1,t);vertical={}
    for d in range(maxgap+1):
        i=-d
        current=K(i,t)
        H=combine((1,current),(-1,prevK))
        if d:vertical=combine((1,vertical),(d,H))
        prevK=current
        result=combine((2*D,H),(4*D,vertical),(4*D,skew(i,'Y',t)),(-1,U(current)),(1,K(i,inside)))
        yield d,combine((1,P(result)),(4*D**3,skew(i,'Z',b)))
def price():
    n=196000000000;v=F(sum(k*z for k,z in enumerate(w['c'],1)),D)
    eta=F(576,2**59);cap=F('2.49843613')
    rate=v+(n+2)*eta/4
    assert rate<F('2.498436126')<cap
    assert F('2.498388')+(n+2)*eta/4>cap
    assert v+F(n+2,4*10**15)>cap
    assert (577000-6)**2-n*F('1.698')==114076036
    return str(rate),str(cap-rate)
def main():
    # Independently generated vector products are compared against the exact
    # sparse maps, with missing keys interpreted as zero in both directions.
    spec=spec_from_file_location('article_certificate',prog)
    ext=module_from_spec(spec);spec.loader.exec_module(ext)
    assert ext.WITNESS==w
    wall=ext.Wall(w)
    total=0;matches=0;nonzero=0
    gaps=range(18)
    sparse={}
    for d in gaps:
        col=defaultdict(dict)
        for (i,j),u in wall.contact(d).items():
            assert u!=0
            col[j][i]=u
        sparse[d]=col
        lo=min(min(x)for x in col.values())//3;hi=max(max(x)for x in col.values())//3
        a=min(col)//3;b=max(col)//3
        count=(hi-lo+24)*(b-a+24)
        assert (lo,hi,a,b)==(-61-(d if d<=14 else 9),71,-61,71-min(d,9)),d
        if d<17:total+=count
        print('gap',d,lo,hi,a,b,count,flush=True)
    assert sparse[16]==sparse[17]
    # All three channels, one additional height on each side of the uniform support.
    for j in range(-62*3,73*3):
        for d,out in all_columns(j,17):
            assert out==sparse[d].get(j,{}),(d,j,list(out.items())[:2],list(sparse[d].get(j,{}).items())[:2])
            matches+=1
            nonzero+=len(out)
    assert total==415065 and matches==7290 and nonzero==1333656
    assert sum(156*(156+d) for d in range(17))==434928
    print("PASS all columns including the stabilization check at gap 17")
    print("PASS 415065 root pairs, 7290 columns, 1333656 nonzero entries")
    rate,slack=price()
    print("Rate and positive margin:",rate,slack)
if __name__=='__main__':main()
