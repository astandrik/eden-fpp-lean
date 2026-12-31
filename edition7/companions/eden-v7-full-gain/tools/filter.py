"""U5a via sets with no exits. Side signatures are families of possible central lag masks."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from codes import *
N=875
@cache(None)
def bits(A):return tuple(k for k in range(3)if (A>>k)&1)
@cache(None)
def rows(u):
    return tuple(A for A in range(8) if all(
        i in occupied(u) and all(k not in occupied(u)or k in bits(A)for k in (i-1,i+1))
        for i in bits(A)))
@cache(None)
def cross(h,w,a,b):
    return all(k+h<4 and (k+h not in occupied(w) or k+h in bits(b))for k in bits(a))
@cache(None)
def sides(u,w,h,x):
    seen={0:0}
    for a in rows(u):
        for b in rows(w):
            if cross(h,w,a,b) and cross(-h,u,b,a) and all(-k>x+3 for k in bits(b)):
                seen[a]=b
    if seen[0]:return {0:seen[0]}
    return seen
def clamp(h):return max(-4,min(4,h))
def gate(x,c):return max(-6,min(-3,x if c==3 else x-5))
@cache(None)
def sig(u,w,h,x):
    z=sides(u,w,h,x)
    return 0 if z[0] else sum(1<<a for a in z)
@cache(None)
def tags(u):
    return sorted(set(sig(u,w,h,x)for w in masks for h in range(-4,5)for x in range(-6,-2)))
@cache(None)
def unlinked(d,u,v,l,r):
    for a,b in product(range(8),repeat=2):
        if (a or b) and (l>>a)&1 and (r>>b)&1 and cross(d,v,a,b) and cross(-d,u,b,a):
            return (a,b)
    return None
@cache(None)
def rect(d,u,v):
    choices=defaultdict(list)
    for l in tags(u):
        if not l:continue
        rr=tuple(r for r in tags(v)if r and not unlinked(d,u,v,l,r))
        if rr:choices[rr].append(l)
    return tuple((tuple(ll),rr)for rr,ll in choices.items())
@cache(None)
def signature_row(u,h):return tuple(sig(u,w,h,gate(x,c))for x,w,c in meta)
@cache(None)
def total(u,d,vals,volatile):
    return sum(t in vals for h in range(-43,35+d)for i,t in enumerate(signature_row(u,clamp(h)))if i in volatile)
def authored():
    spare0=[i for i,(x,u,c)in enumerate(laws) if (x==-10 and c)or(x==14 and u)]
    assert len(spare0)==52
    return frozenset(i for i in range(N) if i not in spare0[:47])
