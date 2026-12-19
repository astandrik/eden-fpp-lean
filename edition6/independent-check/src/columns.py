"""Compute all integral contact columns together, via the adjoint of the outer map.
Each input index is one digit in a signed integer. The separate upper coordinate bounds
are propagated through integer operations and checked before extracting the result.
"""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from kernel import *
from collections import defaultdict
from functools import lru_cache

PREC=512
I_MAX=3*(53+20)
J_MAX=3*53
MASK_BIG=(1<<PREC)-1
HALF=1<<(PREC-1)
repeat=((1<<(PREC*I_MAX))-1)//MASK_BIG
center=repeat*HALF
class Bundle:
    __slots__=('bits','size')
    def __init__(self,z=0,c=0):
        self.bits=z;self.size=c
    def plus(self,w):
        return Bundle(self.bits+w.bits,self.size+w.size)
    def scale(self,k):
        return Bundle(self.bits*k,self.size*abs(k))
    def shift(self,k):
        step=3*PREC*abs(k)
        assert k>=0
        return Bundle((self.bits<<step)&((1<<(PREC*I_MAX))-1),self.size)
    def __add__(self,z):return self.plus(z)
    def __sub__(self,z):return Bundle(self.bits-z.bits,self.size+z.size)
    def unpack(self,n):
        assert 0<n<=I_MAX and self.size<HALF
        shifted=(self.bits+center)%(1<<(n*PREC))
        b=shifted.to_bytes(n*(PREC//8),'little')
        return [int.from_bytes(b[k:k+64],'little')-HALF for k in range(0,len(b),64)]
def encode(values):
    vals=list(values)
    assert len(vals)==I_MAX
    h=max(map(abs,vals));assert h<HALF
    b=b''.join((v+HALF).to_bytes(64,'little')for v in vals)
    return Bundle(int.from_bytes(b,'little')-center,h)
@lru_cache(None)
def packatom(i):
    return encode(atom(k,a,i)for k in range(-21,52)for a in colors)
@lru_cache(None)
def packext(i):
    return encode(ext(i-3*k,a)for k in range(-21,52)for a in colors)
def dot(td,fn):
    val=0;h=0
    for i,w in td:
        x=fn(i)
        val+=w*x.bits
        h+=abs(w)*x.size
    return Bundle(val,h)
@lru_cache(None)
def packG(u,i):
    v=packext(i).scale(B) if i>=0 and i%3==0 else Bundle()
    return v+dot(Wrows[u].get(i,()),packext)
@lru_cache(None)
def pcol(i):
    t,j=divmod(i,3)
    return tuple((k,p(k,i))for k in range(3*(t-7),3*(t+8))if p(k,i))
@lru_cache(None)
def packPG(u,i):
    return dot(pcol(i),lambda j:packG(u,j))
def update(z,mat,fn,a=0,b=0,t=False,s=1):
    for (i,j),w in mat.items():
        if t:i,j=j,i
        x=fn(i+a)
        if x.size==0:continue
        y=z[j+b]
        y.bits+=s*w*x.bits
        y.size+=abs(s*w)*x.size
def multiplyP(x):
    w=defaultdict(Bundle)
    for i,v in x.items():
        if v.size==0:continue
        for j,a in pcol(i):
            y=w[j]
            y.bits+=a*v.bits
            y.size+=abs(a)*v.size
    return w
@lru_cache(None)
def piece(u):
    locP,z,rl,rr=terms(u)
    a=defaultdict(Bundle);b=defaultdict(Bundle)
    update(a,locP,packext);update(a,rl,packatom)
    update(b,z,packatom);update(b,rr,packext)
    return a,b

def data(d,u,v):
    shift=3*d
    a,b=piece(u)
    lp=defaultdict(Bundle,{k-shift:Bundle(w.bits,w.size) for k,w in a.items()})
    lg={k-shift:w for k,w in b.items()}
    update(lp,movement(u,v,d),packext,b=-shift,s=S*D)
    # First two terms contribute to E_y as K_v(P L_P + L_G)
    temp=multiplyP(lp)
    for i,val in lg.items():
        temp[i]=temp[i]+val
    co=defaultdict(Bundle,{k:w.scale(B)for k,w in temp.items()if k>=0 and k%3==0})
    update(co,W[v],lambda i:temp[i])
    a0=defaultdict(Bundle)
    _,z,rl,rr=terms(v)
    pg=lambda i:packPG(u,i)
    gg=lambda i:packG(u,i)
    update(co,side(v,u,-d),pg,a=shift,t=True)
    update(co,rr,gg,a=shift,t=True)
    update(a0,rl,pg,a=shift,t=True)
    update(a0,z,gg,a=shift,t=True)
    # Direct jump term, including both orientations.
    if d<=2:
        up=maskmatrix(d,u,v);down=maskmatrix(-d,v,u)
        J=jump(packext,d)
        for i in range(9):
            v0=dot(enumerate(row[i]+down[i][j] for j,row in enumerate(up)),lambda j:J[j]).scale((B*D)**2//4)
            if i<5:
                co[3*(i-1)]=co[3*(i-1)]+v0
                co[3*(i-2)]=co[3*(i-2)]-v0
            else:
                t=(7,8,10,11)[i-5]
                co[t]=co[t]+v0
    px=multiplyP(co)
    for i,w in a0.items():px[i]=px[i]+w
    return px
def columns(d,u,v,trace=False):
    px=data(d,u,v)
    assert not any(t.size and (k//3>31 or k//3< -21)for k,t in px.items())
    out=[];tail=Bundle();top=0
    for k in range(31,-22,-1):
        tail=tail+px[3*k]
        for a in colors:
            word=tail.scale(A)+px[3*k+1].scale(vec(a,1))+px[3*k+2].scale(vec(a,2))
            top=max(top,word.size)
            out.append(word.unpack(3*(53+d)))
    if trace:print('bits',top.bit_length())
    return [out[(52-k)*3+a]for k in range(53)for a in colors]
def test(d,u,v):
    t0=monotonic()
    C=columns(d,u,v,True)
    t1=monotonic()
    stat=sorted([w for col in C for w in col])
    print((d,u,v),'range',stat[0]/UNIT,stat[-1]/UNIT,'neg',sum(w<0 for w in stat),
          'zero',stat.count(0),'elapsed',round(t1-t0,3),flush=True)
    for i,j in ((0,0),(63,63),(72,72),(77,61),(111,102),(3*(52+d),158),(3*(39+d),41),(63,129)):
        ex=triplet(d,u,v,i,j)
        assert C[j][i]==ex,(d,u,v,i,j,C[j][i],ex)
    assert len(set(C[0]))>0
if __name__=='__main__':
    for case in [(0,8,8),(0,0,0),(1,7,0),(2,3,1),(4,1,7),(14,2,0),(18,10,10),(19,8,6),(20,7,7)]:
        test(*case)
