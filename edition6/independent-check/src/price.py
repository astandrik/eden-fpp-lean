"""Directed integer pilots. Jet scales 2^78 and 2^61. Price scale 2^61."""
import sys,ctypes as ct
from pathlib import Path
from array import array
sys.path.insert(0,str(Path(__file__).resolve().parent))
from columns import *
dll=ct.CDLL(str(root/'tmp'/'price.dylib'))
def function(name,n):
    f=getattr(dll,name)
    f.restype=None
    f.argtypes=[ct.c_int]+[ct.c_void_p]*n
    return f
from pointers import addr
price=function('price',8)
suspect=function('suspect',4)
one=1<<61
def new(k):return array('q',[0])*k
def ints(seq):return array('q',seq)
def bounds(it,den,bits,cap):
    w=array('q')
    for x in it:
        a,r=divmod(x<<bits,den)
        assert abs(a)+bool(r)<cap
        w.append(a);w.append(int(r!=0))
    return w
@cache(None)
def dataL():return bounds((x for c in catalogue()for x in c),M,61,1<<62)
@cache(None)
def dataQ(u):return bounds((x for h,k in product(offsets,range(828))for x in projJ(u,h,k)),4*S*A*D,78,1<<58)
@cache(None)
def dataB(v,dh,n):
    return bounds((x for h in offsets for i in range(n)for x in jpg(v,i//3-21,i%3,max(0,h)-dh)),B*A*D**2,61,one)
def calc(d,u,v,C):
    n=len(C)
    base=ints(t for y in C for t in y[48:138])
    V,T,low,first=new(4140*n),new(4140*n),new(n),new(n)
    price(n,*map(addr,(dataL(),dataQ(u),dataB(v,d,n),base,V,T,low,first)))
    return n,V,T,low,first
def scan(d,u,v):
    start=monotonic()
    raw=columns(d,u,v)
    C=[[min((x<<61)//UNIT,one)for x in col]for col in raw]
    assert min(map(min,C))>=-one
    sec=monotonic()
    left=calc(d,u,v,C);right=calc(-d,v,u,list(zip(*C)))
    print((d,u,v),round(sec-start,2),round(monotonic()-sec,2))
    for lab,part,other in [('L',left,right),('R',right,left)]:
        n,V,T,low,first=part
        o=new(4140)
        upper=other[3][48:138]
        suspect(n,*map(addr,(dataL(),V,upper,o)))
        print(lab,'minT',min(low)/one,'minV',min(first)/one,
              'negV',sum(x<0 for x in V),'badJ',sum(x<0 for x in first),
              'rangeJ',[(i//3-21)for i in range(0,n,3)if min(first[i:i+3])<0],
              'activeL',sum(x<0 for x in o),'min',min(o)/one,flush=True)
if __name__=='__main__':
    for q0 in [(0,8,8),(0,0,0),(1,7,0),(2,3,1),(4,1,7),(14,2,0),(18,10,10),(19,8,6),(20,7,7)]:scan(*q0)
