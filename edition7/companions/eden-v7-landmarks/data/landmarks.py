"""Exact witnesses for a predetermined landmark schedule, on the original v7 rates."""
from fractions import Fraction as Q
from functools import lru_cache
from math import isqrt, floor, ceil
import json, sys
assert __debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode

m = Q(40169171120966, 10**14)
u = Q(10**17, 244709069338783178)
C = Q(6931471808, 10**10)
Z = 24*C
GRID = 10**12

def odd(x):
    """odd3(x-1) for x >= 1."""
    assert x >= 1
    a = (x-1)/(x+1)
    return 2*(a + a**3/3 + a**5/5)

def root(x):
    assert x >= 0
    y = Q(1+isqrt(floor(x*GRID**2)), GRID)
    assert (y-Q(1,GRID))**2 <= x < y**2
    return y

@lru_cache(None)
def constants(n):
    k = (8*n-1).bit_length()
    assert n > 0 and 2**(k-1) < 8*n <= 2**k
    v = k*C-odd(Q(2**k, 8*n))
    p, t, r = root(n*u), root(v), root(2*(v+Z)/(m*n))
    M = (p+t)**2+n%2
    return k,p,t,r,M

def small(n,a):
    r = constants(n)[3]
    return 0 < a <= n*m and odd(n*m/a) >= r + r*r/2

def large(M,b):
    return M+Z <= b and (b-M-Z)**2 >= 2*M*Z

def cert(n, a=None, b=None):
    k,p,t,r,M = constants(n)
    if a is None:
        # For fixed n, odd(n*m/a) decreases with a.
        l,h = 0,floor(n*m)+1
        while l+1<h:
            j = (l+h)//2
            if small(n,j): l = j
            else: h = j
        a = l
        assert not small(n,a+1)
    if b is None:
        b = ceil(M+Z+root(2*M*Z))
        if large(M,b-1): b -= 1
        assert not large(M,b-1)
    assert small(n,a) and n*m < 2*a and large(M,b)
    return dict(n=n,a=a if type(a) is int else str(a),b=b,k=k,
                p=str(p),t=str(t),r=str(r),powers=0)

def find(T,side):
    """Prune only by one-sided bounds valid on the entire integer subinterval."""
    reached = side == 'reached'
    if reached:
        start,end = 1,floor(T/u) # Larger n have p^2 >= n*u > T.
    else:
        start,end = floor(T/m)+1,floor(2*T/m)
        assert end*m <= 2*T # n*m/a < 2 for every a>T up to end.
    def scan(l,h):
        # k*C-odd(2^k/(8*n)) increases within each dyadic block.
        # At a change in k its old ceiling k*C is below the new floor
        # (k+1)*C-odd(2), so p and t at l bound the whole block below.
        _,p,t,_,_ = constants(l)
        if reached:
            # Omitting parity gives a necessary test for the whole interval.
            if not large((p+t)**2,T): return None
        else:
            # The smallest v is at l and the largest n at h. Using these
            # separately bounds the required rounded r below for the block.
            v = (8*l-1).bit_length()
            v = v*C-odd(Q(2**v,8*l))
            r = root(2*(v+Z)/(h*m))
            if odd(h*m/T) <= r + r*r/2: return None
        if l==h:
            if reached:
                return cert(l,b=T) if large(constants(l)[4],T) else None
            a = T+Q(1,100)
            # The six test cases all admit this explicit strict margin.
            assert small(l,a), (T,l)
            return cert(l,a=a)
        j=(l+h)//2
        branches=((l,j),(j+1,h))
        if reached: branches=branches[::-1]
        for lo,hi in branches:
            result=scan(lo,hi)
            if result is not None: return result
        return None
    assert odd(Q(2)) < C
    return scan(start,end)

def inverse(T):
    a,b = find(T,'reached'), find(T,'excluded')
    assert a['n'] < b['n'] and a['b'] <= T < Q(b['a'])
    return dict(time=T,minimum=a['n'],maximum=b['n']-1,reached=a,excluded=b)

def main():
    ns=[10**j for j in range(3,9)]
    distances=[cert(n) for n in ns]
    fronts=[inverse(n) for n in ns]
    marks=ns+[f[s]['n'] for f in fronts for s in ('reached','excluded')]
    assert len(set(marks))==len(marks)==18
    assert Q(1,2*10**5)+Q(167,2**25)<Q(1,10**5)
    return dict(distances=distances,fronts=fronts,marks=marks,unused=23,
                constants=dict(m=str(m),u=str(u),log2_ceiling=str(C),z=str(Z)))
if __name__=='__main__':
    print(json.dumps(main(),indent=2))
