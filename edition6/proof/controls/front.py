#!/usr/bin/env python3
"""Exact small examples from the v6 upper-bound proof. All coordinates are global.

This is a readable independent calculation of (U4)–(U10) on the named
examples, using the integer input arrays only. It is not an all-grid check.
Run python3 -IB -S front.py path/to/src.
"""
import hashlib
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path
import json
import re
import sys
if not (__debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode):
    raise SystemExit("Use python3 -IB -S front.py path/to/src")
A, D, B = 10**12, 10**16, 10**17
PINS = {
    "W6Data":"ab51e56b0015e479b0dddb190bfe613f98d2fcb2e44e39c47279852fb01e0b87",
    "W6Gauge":"d440c8ff8a9e1479d734c889258e9cb3fb6f126f99158c65ff9cbd07bbcc958b",
    "X6Lower170":"a7a536c476586bb2da5a44f005a615b357dfe8d2d0410bce92eeafd2a3e45562"
}

def read(src, key):
    raw = (src/(key+".lean")).read_bytes()
    assert hashlib.sha256(raw).hexdigest() == PINS[key]
    return raw.decode()

def extract(text, name):
    v, = re.findall(r'^def '+name+r' : List (?:Int|Nat) := (\[.*\])$',text,re.M)
    return json.loads(v)

def parse_entry(word):
    m = re.fullmatch(r'Int\.(ofNat|negSucc) (0x[0-9a-f]+)', word)
    assert m
    x = int(m[2],16)
    return x if m[1]=="ofNat" else -1-x

def block(text, name, addr, sign):
    rows = {}
    for u, i, line in re.findall(r'^private def entry'+name+r'(\d+)_(\d+) : List Int := \[(.*)\]$',text,re.M):
        key = int(u),int(i)
        assert key not in rows
        rows[key] = list(map(parse_entry,line.split(', ')))
    assert len(rows)==len(addr)*11
    mat = {}
    # Return by flattened output address. Offset zero denotes the leader.
    for u in range(11):
        for i,p in enumerate(addr):
            assert len(rows[u,i])==len(addr)
            for j in range(len(addr)):
                assert rows[u,i][j]==sign*rows[u,j][i]
            mat[u,p] = [(q,F(a,B)) for q,a in zip(addr,rows[u,i],strict=True) if a]
    return mat

def cached(fn):
    return lru_cache(None)(fn)

def blank(i):
    return F(i%3==0)

def proj(v):
    return lambda i: v(i) if i%3==0 else F(0)

def experiment(src):
    text=read(src,"W6Data")
    masks=extract(text,"masks")
    assert masks==[8,9,10,11,12,13,14,15,0,4,6]
    shift=extract(text,"theta")
    mat={k:block(text,k,extract(text,p),1 if k=="K"else -1)
         for k,p in [('K','sites'),('X','skew'),('Z','raw')]}
    taps={(int(i),int(j)):json.loads(q) for i,j,q in
          re.findall(r'^  \| ([012]), ([012]) => (\[.*\])$',text,re.M)}
    assert len(taps)==9 and sum(taps[0,0])==D
    for (i,j),v in taps.items():
        assert len(v)==15 and v==taps[j,i][::-1]
        if i or j:assert v[0]==v[-1]==0
    c,w=(list(map(lambda v:F(v,B),extract(text,s)))for s in ("shifts","pp"))
    speed=sum((i+1)*x for p in (c,w) for i,x in enumerate(p))
    assert speed==F(244506386786418781,B)
    spec=read(src,"W6Gauge").split("def auxSpecs",1)[1].split(':= [',1)[1].split(']',1)[0]
    aux=[tuple(map(int,z)) for z in re.findall(r'\((-?\d+),([12]),([12]),(-?\d+)\)',spec)]
    assert len(aux)==33 and max(abs(q[0]) for q in aux)==8

    def apply(k,r,v,i):
        h,u=r
        p=i-3*h
        if k=='K' and p>=21:
            return v(i) if i%3==0 else F(0)
        return sum((a*v(q+3*h) for q,a in mat[k].get((u,p),[])),F(0))

    @cached
    def P(v):
        @cached
        def conv(i):
            y=i-i%3
            return sum((z*v(y+q+3*(7-a)) for q in range(3)
                        for a,z in enumerate(taps[i%3,q]) if z),F(0))/D
        return conv

    @cached
    def G(r,v):
        return cached(lambda i:apply("K",r,P(v),i))

    def chain(rows):
        s=blank
        for r in reversed(rows):s=G(r,s)
        return s

    def atom(x,a):
        def step(i):
            y,j=divmod(i,3)
            if not j:return F(y>=x)
            if y!=x:return F(0)
            return F((1,-1,0)[a] if j==1 else (1,1,-2)[a])-F(shift[j],A)
        return step

    def sites(r):
        h,u=r
        return [h]+[h-k for k in range(1,5) if not masks[u]&(1<<(k-1))]

    def insert(r,x):
        a=set(sites(r))|{x}
        h=max(a)
        flag=sum(1<<(k-1) for k in range(1,5) if h-k not in a)
        out=h,masks.index(flag if flag in masks else flag|8)
        assert set(sites(out))<=a
        return out

    def potential(rows):
        f=chain(rows)
        lo=min(r[0]for r in rows)-4
        hi=max(r[0]for r in rows)+7*len(rows)+1
        # Account also for the reference step at zero.
        return sum(P(blank)(i)*(F(i>=0 and i%3==0)-f(i))
                   for i in range(3*min(lo,0),3*max(hi,1)))

    # For the examples the auxiliary channels are supported at levels
    # -39 through 22. All tests below are repeated with a wider summation.
    def evaluate(radius):
        levels=range(-radius,radius+1)
        slots=range(-3*radius,3*radius+3)
        def skew(a,b):
            return sum(F(z,B)*(a(3*t+i)*b(3*(t+r)+j)-a(3*t+j)*b(3*(t-r)+i))
                       for r,i,j,z in aux for t in levels if a(3*t+i) or a(3*t+j))
        def current(a,b):
            x=P(a)
            def term(v,k,idx):
                return sum(x(i)*(v(i+3*k)-v(i-3*k)) for i in idx if x(i))
            return (sum(z*term(b,k,slots)for k,z in enumerate(c,1))+
                    sum(z*term(P(b),k,map(lambda t:3*t,levels))for k,z in enumerate(w,1))+
                    skew(a,b))
        def face(r,a,b,other):
            pa,pb=P(a),P(b)
            def edit(x):
                n=insert(r,x)
                if n==r:return F(0)
                return sum(pa(i)*(G(r,b)(i)-G(n,b)(i)) for i in
                           range(3*(r[0]-3),3*(n[0]+7)))
            along=sum(edit(x+j)for x in sites(r)for j in (-1,1))
            across=sum(edit(x)for x in other)
            raw=sum(a(i)*apply('Z',r,b,i) for i in slots if a(i))
            conv=sum(pa(i)*apply('X',r,pb,i) for i in slots if pa(i))
            return (2*along+4*(across+raw+conv)
                    -current(a,G(r,b))+current(G(r,a),b))
        def contact(r,t,a,b):
            return face(r,a,G(t,b),sites(t))+face(t,b,G(r,a),sites(r))
        row=(0,8)
        x=atom(0,0)
        raw=contact(row,row,x,x)
        paid=contact(row,row,G(row,x),G(row,x))
        assert F(-849124,10**9)<raw<F(-849123,10**9)<0
        assert F(228499,10**9)<paid<F(228500,10**9)
        lo=(0,7)
        def separated(q,p):
            a=blank
            b=G((19,p),blank)
            t=(19,q)
            first=skew(a,G(lo,G(t,b)))
            second=skew(b,G(t,G(lo,a)))
            assert first==0 and second==skew(b,G(t,proj(P(a))))
            return -first-second
        left=separated(8,7)
        right=separated(7,8)
        Q=562200702420875275660855890899913025252143551556448181692152241376909918399016
        assert -left==right==F(Q,10**83)
        # A single reachable full row. Sum the actual successors in both orders.
        r=(0,7)
        indexes=[r[1]]
        for xx in range(1,5):
            r=insert(r,xx)
            indexes.append(r[1])
        assert indexes==[7,6,4,0,8] and len(sites(r))==5
        base=potential([r])
        horizontal=sum(potential([insert(r,x+j)])-base for x in sites(r)for j in (-1,1))
        low=sum(potential([(x,7),r])-base for x in sites(r))
        high=sum(potential([r,(x,7)])-base for x in sites(r))
        virtual=contact((r[0]-40,7),r,blank,blank)
        assert horizontal==1 and low==high>0 and virtual>0
        assert 2*virtual==4*(horizontal+low+high-speed)
        assert horizontal+low<speed
        def integer(q,n):
            z=q*10**n
            assert z.denominator==1
            return z.numerator
        # The projected scale is 10^139 M^2 = 36 * 10^253.
        return dict(raw_E139=integer(raw,139),mixed_E139_M2=integer(paid*36,253),
                    two_rims_E83=[-Q,Q],birth=str(low),one_end=str(virtual),speed=str(speed))

    assert [P(blank)(i)*D for i in range(3)]==[D,1846461647540456,-489644990172427]
    short=evaluate(56)
    assert short==evaluate(70)
    sheet=read(src,"X6Lower170")
    word,=re.findall(r'^def c78 : ℕ := (0x[0-9a-f]+)$',sheet,re.M)
    prefix=[((int(word,16)>>(63*i))%(1<<63))-(1<<62) for i in range(13)]
    assert max(prefix)-prefix[-1]==8872
    return dict(sources=PINS,first_prefix=max(prefix),last_prefix=prefix[-1],**short)

if __name__=="__main__":
    if len(sys.argv)!=2:raise SystemExit("Supply a source directory")
    print(json.dumps(experiment(Path(sys.argv[1])),indent=2,sort_keys=True))
