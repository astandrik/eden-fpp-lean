"""Exact finite matrices reconstructed for PR1184 using integer CDFs and sparse products."""
from collections import defaultdict
from functools import lru_cache as cache
from fractions import Fraction as Q
from itertools import combinations, product
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from read_witness import load,root,spare,sha
from time import monotonic
from math import gcd
import json

raw=(root/'data/integer.json').read_bytes()
assert sha(raw)=='77edb81c5dcd151acbc9c325c00e34204738d5c6e559acf523a7455c443a8dee'
q=load(raw)
g=q['ALIEN_UPPER_GAUGE_V3']
A,D,S,B=10**12,10**16,10**17,10**17
M=6*B*A*A*D
UNIT=S*B*B*A*A*D**4
MASK=q['masks']
assert MASK==[8,9,10,11,12,13,14,15,0,4,6] and q['depth']==5
assert (q['markScale'],q['siteScale'],q['scale'],g['M_J_scale'],g['rim_pp_scale'],g['rim_raw_scale'])==(A,B,S,2*S,S,S)
assert all(t==0 for row in g['W_phi']for t in row)
assert (q['bottom'],q['low'],q['high'],q['last'])==(-3,-4,4,8)
assert q['colors']==[2,3]and q['auxFlux']==[2,3,4]
assert g['R_PP']==4 and g['R_AUX']==8 and g['D_A']==2 and g['CORE_DHS']==[-1,0,1]
assert g['OFFS_A']==[-6,-3,0,3,6,7,8,9,10,11] and g['SC_IDX']==[0,1,2,3,4,7] and g['AX_IDX']==[5,6,8,9]
assert len(q['shifts'])==8 and len(g['rim_pp'])==4
SITES=(-9,-6,-3,0,3,6,7,8,9,10,11,12,15,18)
AUX=(-12,*SITES,13,14,21,24)
AUX=tuple(sorted(AUX))
RAW=tuple(q['rawSupport'])
assert RAW==tuple(range(3,4))+tuple(range(6,16))+(18,)
masks=range(11)
colors=range(3)
offsets=range(-2,3)
XA=tuple(product(range(-10,16),colors))
laws=tuple((x,u,a)for x in range(-10,16) for u in (masks if x!=15 else [0]) for a in colors)
plan=[(d,u,v)for d in range(21)for u in masks for v in masks if d or u<=v]
assert len(laws)==828 and len(plan)==2486
bias=q['bias']
P=q['steps']
def mark(a,i):
    return int(a<i)-i*int(a==i)
def vec(a,i):
    assert 0<i<3
    return A*mark(a,i)-bias[i]
def atom(t,a,i):
    k,r=divmod(i,3)
    if r==0:return A*int(k>=t)
    return vec(a,r)*int(k==t)
def p(i,j):
    t,c=divmod(i,3);u,a=divmod(j,3)
    return P[7+t-u][c][a] if abs(u-t)<=7 else 0
@cache(None)
def ext(z,a):
    t=z//3
    return sum(p(z,3*k)*A for k in range(max(t-7,0),t+8))+sum(p(z,c)*vec(a,c)for c in (1,2))
def add(t,i,j,x):t[i,j]+=x
def transpose(t,s=1):return {(j,i):s*x for (i,j),x in t.items()if x}
def clean(t):return dict(sorted((k,x)for k,x in t.items()if x))
def scaled(t,s):return {k:s*x for k,x in t.items()if s*x}
def accum(target,t,scale=1,a=0,b=0):
    for (i,j),x in t.items():
        target[i+a,j+b]+=scale*x
def productmat(t,u):
    s=defaultdict(list);z=defaultdict(int)
    for (a,b),q in u.items():s[a].append((b,q))
    for (a,c),v in t.items():
        for b,w in s[c]:z[a,b]+=v*w
    return clean(z)
def skew(t,x):
    r={}
    for (i,j),q in zip(t,x,strict=True):r[i,j],r[j,i]=q,-q
    return clean(r)
W=[];Y=[];Z=[]
for u in masks:
    w={(i,j):t-B*int(i==j and i%3==0 and i>=0)
       for i,row in zip(SITES,q['sites'][u],strict=True)for j,t in zip(SITES,row,strict=True)}
    assert w==transpose(w) or clean(w)==transpose(w)
    W.append(clean(w))
    Y.append(skew(((i,j)for i,j in combinations(AUX,2)if i//3<=4 or i%3 or j%3),q['flux'][u]))
    Z.append(skew(combinations(RAW,2),q['rawFlux'][u]))
    for mat in (Y[u],Z[u]):assert mat==transpose(mat,-1)
def sparse_rows(t):
    r=defaultdict(list)
    for (i,j),v in t.items():
        r[i].append((j,v))
    return r
Wrows=[sparse_rows(t)for t in W]
@cache(None)
def G(u,k,a,i):
    v=B*ext(i-3*k,a) if i>=0 and i%3==0 else 0
    return v+sum(z*ext(j-3*k,a)for j,z in Wrows[u].get(i,()))
@cache(None)
def PG(u,k,a,i):
    r=i//3
    return sum(p(i,j)*G(u,k,a,j)for j in range(3*(r-7),3*(r+8)))
def law(u,k,a):
    out=[]
    for t in range(-3,23):
        delta=G(u,k,a,3*t)-G(u,k,a,3*t-3)
        z1=A*G(u,k,a,3*t+1)+delta*bias[1]
        z2=A*G(u,k,a,3*t+2)+delta*bias[2]
        h=[2*A*delta+3*z1+z2,2*A*delta-3*z1+z2,2*A*delta-2*z2]
        assert min(h)>=0 and sum(h)==6*A*delta
        assert all(sum(mark(i,b)*v for i,v in enumerate(h))==6*z for b,z in [(1,z1),(2,z2)])
        out.extend(h)
    assert sum(out)==M and len(out)==78
    return tuple(out)
@cache(None)
def catalogue():return tuple(law(u,k,a)for k,u,a in laws)
def occupied(u):return [0]+[k for k in range(1,5)if not(MASK[u]>>(k-1)&1)]
def move(u,h):
    assert h not in [-x for x in occupied(u)] and h>-5
    delta=max(h,0)
    live={delta+x for x in occupied(u)}|{delta-h}
    bits=sum(1<<(i-1)for i in range(1,5)if i not in live)
    target=bits if bits in MASK else bits|8
    assert target in MASK and set(occupied(MASK.index(target)))<=live
    return delta,MASK.index(target)
@cache(None)
def movement(u,v,dh):
    arrivals=defaultdict(int)
    for i in occupied(u):
        arrivals[1-i]+=2
        arrivals[-1-i]+=2
    for i in occupied(v):
        arrivals[dh-i]+=4
    r=defaultdict(int)
    for h,c in arrivals.items():
        if h<=-5 or -h in occupied(u):continue
        d,t=move(u,h)
        for x in range(0,3*d,3):r[x,x]+=B*c
        accum(r,W[u],c)
        accum(r,W[t],-c,3*d,3*d)
    r=clean(r)
    assert r==transpose(r)
    return r
def jumps(weights):
    return {k*s:s*w for k,w in enumerate(weights,1)for s in (1,-1)if w}
def rimpp(u):
    # symmetrize KPU, keeping its half-plane term only across the origin
    h=defaultdict(int)
    for k,v in jumps(g['rim_pp']).items():
        for (i,j),w in W[u].items():
            t=j//3
            for n in range(t-7,t+8):
                h[i,3*(n+k)]+=w*p(j,3*n)*v
        for x in range(11):
            for y in range(-11,0):
                h[3*x,3*y]+=B*v*p(3*x,3*(y-k))
    accum(h,transpose(h))
    h=clean(h)
    assert h==transpose(h)
    assert all(-14<=i//3<=17 and -14<=j//3<=17 for i,j in h)
    return h
def comm(u):
    h=defaultdict(int)
    for k,v in jumps(q['shifts']).items():
        if k>0:
            for i in range(0,3*k,3):
                h[i-3*k,i]-=v*B
                h[i,i-3*k]-=v*B
        accum(h,W[u],-v,-3*k,0)
        accum(h,W[u],-v,0,-3*k)
    h=clean(h)
    assert h==transpose(h)
    return h
def auxrim(u):
    V=defaultdict(int)
    for (s,j,l),w in zip(g['RAW_SPECS'],g['rim_raw'],strict=True):
        assert abs(s)<=8 and j in [1,2] and l in [1,2]
        for t in range(-14,18):
            if -14<=t+s<=17:
                V[3*t+j,3*(t+s)+l]+=w
                V[3*(t+s)+l,3*t+j]-=w
    V=clean(V)
    assert V==transpose(V,-1)
    r=productmat(W[u],V)
    assert transpose(r)==scaled(productmat(V,W[u]),-1)
    return r
@cache(None)
def terms(u):
    rr=auxrim(u)
    total=defaultdict(int)
    accum(total,Y[u],4*B*D)
    accum(total,comm(u),D)
    accum(total,rimpp(u))
    return clean(total),scaled(Z[u],4*B*D**3),scaled(transpose(rr),D**2),scaled(rr,D**2)
@cache(None)
def side(u,v,d):
    h=defaultdict(int,terms(u)[0])
    accum(h,movement(u,v,d),S*D)
    return clean(h)
def features(u):
    return [(MASK[u]>>i)&1 for i in range(4)]+[int(u==7)]
@cache(None)
def maskmatrix(d,u,v):
    a=g['M0'][str(d)]
    assert len(a)==9 and all(len(row)==9 for row in a)
    out=[r.copy()for r in a]
    if abs(d)<=1:
        for flag,c in [('ML',u),('MR',v)]:
            for i,k in enumerate(features(c)):
                mat=g[flag][str(d)+','+str(i)]
                assert len(mat)==len(mat[0])==5
                if k:
                    for b,row in enumerate(mat):
                        for t,mx in enumerate(row):
                            out[b][t]+=mx
    return tuple(map(tuple,out))
def jump(get,h):
    return tuple(get(3*(h+i))-get(3*(h+i-1))for i in range(-1,4))+tuple(get(3*h+i)for i in (7,8,10,11))
@cache(None)
def jex(x,a,h):return jump(lambda i:ext(i-3*x,a),h)
@cache(None)
def jpg(u,x,a,h):return jump(lambda i:PG(u,x,a,i),h)
@cache(None)
def projJ(u,dh,tid):
    x,v,a=laws[tid];e=jex(x,a,max(0,-dh))
    T=maskmatrix(-dh,v,u)
    return tuple(-sum(c*b for c,b in zip(e,col))for col in zip(*T))
def pair(x,y):return sum(a*b for a,b in zip(x,y,strict=True))
def tpart(u,v,d,h,tid,i):
    x,a=divmod(i,3)
    return B*D//4*pair(projJ(u,h,tid),jpg(v,x-21,a,max(0,h)-d))
def triplet(d,u,v,i,j):
    x,a=divmod(i,3);x-=21
    y,b=divmod(j,3);y-=21
    def part(d,u,v,x,a,y,b):
        def run(T,f,h):return sum(w*f(k)*h(l-3*d)for (k,l),w in T.items())
        ei=lambda k:ext(k-3*x,a)
        at=lambda k:atom(x,a,k)
        pg=lambda k:PG(v,y,b,k)
        gg=lambda k:G(v,y,b,k)
        _,z,rl,rr=terms(u)
        return run(side(u,v,d),ei,pg)+run(z,at,gg)+run(rl,at,pg)+run(rr,ei,gg)
    ans=part(d,u,v,x,a,y,b)+part(-d,v,u,y,b,x,a)
    if d<=2:
        tx=jex(x,a,d);ty=jex(y,b,0)
        tt=sum(tx[k]*ty[l]*(maskmatrix(d,u,v)[k][l]+maskmatrix(-d,v,u)[l][k])for k,l in product(range(9),repeat=2))
        ans+=tt*(B*D)**2//4
    return ans
def audit():
    assert len(P)==15 and all(len(t)==3 and all(len(j)==3 for j in t)for t in P)
    assert all(m[0][0]>=0 for m in P)and P[0][0][0]>0 and sum(t[0][0]for t in P)==D
    for j,a,t in product(colors,colors,range(15)):
        assert P[t][j][a]==P[14-t][a][j]and abs(P[t][j][a])<=D
        if t in (0,14)and (j or a):assert P[t][j][a]==0
    assert all(ext(3*t,a)>=ext(3*t-3,a)for a in colors for t in range(-7,8))
    cat=catalogue()
    for dh,a in product(offsets,colors):assert not any(jex(15,a,max(-dh,0)))
    for u in masks:
        terms(u)
        for a in colors:
            assert law(u,15,a)==cat[825+a]
            for z in range(-9,69):assert G(u,-10,a,z)==G(u,-11,0,z)
    v=sum((k+1)*a for s in (q['shifts'],g['rim_pp'])for k,a in enumerate(s))
    assert Q(S,v)==Q(10**17,244506386786418781)
    print('Checked P, 828 laws, all 27,225 site signs, 45 scalar monotonicities and price',Q(S,v))
if __name__=='__main__':
    audit()
    print('table stats',len(set(catalogue())),len(terms(0)[0]))
    for d,u,v in [(0,8,8),(2,1,1),(17,1,4),(20,7,7)]:
        print(d,u,v,[(i,j,triplet(d,u,v,i,j)/UNIT)for i,j in [(0,0),(63,63),(102,74),(93,42)]])
