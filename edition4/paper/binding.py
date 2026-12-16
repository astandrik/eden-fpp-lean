"""Check a literal public G01 witness against the integer Lean tables. Stdlib only."""

import ast
from collections import defaultdict
from fractions import Fraction as Q
from functools import cache
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import re
import sys

if not (__debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode):
    raise SystemExit("Use python3.12 -IB binding.py")
here = Path(__file__).resolve().parent
files = {
    "run": here / "external/run.py",
    "lean": here / "src/G01Data.lean",
    "join": here / "src/JoinData01.lean",
    "flux": here / "src/FluxData01.lean",
    "skew": here / "src/SkewData01.lean",
    "current": here / "src/Current01.lean",
}
source = {k:p.read_bytes() for k,p in files.items()}
hashes = {k:sha256(x).hexdigest() for k,x in source.items()}
assert hashes["run"] == "d085ea88c55292255bb814fb5df53736e5728608cc93f72439ed57538b0e80e2"
assert hashes["lean"] == "9205bac5782b7cf5d6c8a92c2bf445736b51a9d391c30a23d966c0e07658a600"
text = {k:v.decode() for k,v in source.items()}

# Only the two literal expressions are decoded. Do not import the published file.
module = ast.parse(source["run"])
lit, = [v.value for v in module.body if isinstance(v,ast.Assign) and
        any(isinstance(t,ast.Name) and t.id=="WITNESS" for t in v.targets)]
tags, = [v.value for v in ast.walk(module) if isinstance(v,ast.Assign) and
         any(isinstance(t,ast.Attribute) and t.attr=="modes" for t in v.targets)]
W = ast.literal_eval(lit)
modes = ast.literal_eval(tags)
assert modes == [(1,-1),(1,1),(2,-1),(2,1)]
assert isinstance(lit,ast.Dict) and len(lit.keys)==len(W)==7
assert set(W)=={"a","D","K","P","c","Y","Z"}
witness_hash = sha256((json.dumps(W,indent=1)+"\n").encode()).hexdigest()
assert witness_hash == "c391a37e80b6ad52909135ede7e97ba87c680ff9011484c615719ec8bd5f7c7c"
D,K,P,C = (W[k] for k in ("D","K","P","c"))
T = range(4)
assert (D,W["a"],len(K),len(P),len(C))==(10**26,-2,18,19,50)
assert all(type(x) is int for x in C)
for M,size in [(K,18)]+[(p,3) for p in P]:
    assert len(M)==size and all(len(r)==size and all(type(x)is int for x in r) for r in M)
assert K==list(map(list,zip(*K)))
assert all(A==list(map(list,zip(*B))) for A,B in zip(P,reversed(P)))
assert [sum(A[u][0] for A in P) for u in range(3)]==[D,0,0]
assert all(A[0][0]>=0 for A in P)
for kind in ("Y","Z"):
    pairs=W[kind]
    assert len({(a,b) for a,b,q in pairs})==len(pairs)
    assert all(type(i)is int for row in pairs for i in row)
    assert all(-3<=a//3<=b//3<=4 and a<b for a,b,q in pairs)
speed=sum(k*w for k,w in enumerate(C,1))
variance=sum(j*j*A[0][0] for j,A in enumerate(P,-9))
assert 0<Q(variance,D)<=Q(1698,1000) and speed>0


def dot(a,b):
    return sum(x*y for x,y in zip(a,b,strict=True))


def atom(x,s,t):
    u,sg=modes[s]
    return (int(t>=x),sg*int(t==x and u==1),sg*int(t==x and u==2)) if x is not None else (1,0,0)


@cache
def pa(x,s,t):
    blocks=[atom(x,s,t+j) for j in range(-9,10)]
    return tuple(sum(dot(M[u],v) for M,v in zip(P,blocks,strict=True)) for u in range(3))


@cache
def block(x,s):
    p=[z for t in range(-2,4) for z in pa(x,s,t)]
    return [dot(r,p) for r in K]


def image(x,s,t,free=False):
    if not free and t< -2:
        return (0,0,0)
    if free or t>3:
        return (D*pa(x,s,t)[0],0,0)
    j=3*(t+2)
    return tuple(block(x,s)[j:j+3])


def read_list(body):
    assert re.fullmatch(r"[\s0-9,\[\]()\-]+",body)
    return ast.literal_eval(body)


def rows():
    src=text["lean"]
    records=re.findall(r"^def (\w+) : Row01 :=\s*(\[[^\]]*\])",src,re.M)
    assert len(records)==101
    parsed={name:read_list(v) for name,v in records}
    assert len(parsed)==101
    order=re.search(r"def rows01 : List Row01 :=\s*\[([^\]]*)\]",src)[1]
    assert [n.strip() for n in order.split(",")]==[f"center01_{j:02}"for j in range(96)]
    assert f"def den01 : ℕ := {2*D**2}\n" in src
    for literal in ("[free01_0, free01_1, free01_2, free01_3].getD s.val []",
                    "rows01.getD ((x + 11).toNat * 4 + s.val) []","if x < -11 then blank01",
                    "else if x ≤ 12 then center01 x s","else shiftRow01 x (free01 s)",
                    "shiftRow01 i (table01 (shiftAtm01 (-i) a))",
                    "a.map fun p ↦ (i + p.1, p.2)","r.map fun p ↦ (p.1, i + p.2.1, p.2.2)",
                    "r.map fun p ↦ ((p.1 : ℝ) / den01, p.2)"):
        assert src.count(literal)==1
    return parsed


def check_row(row,x,s,free=False):
    # Inverse transform: compare the reconstructed CDF and both marks, not
    # the output of a second implementation of the forward sign splitter.
    keys=[(t,u) for w,t,u in row]
    assert keys==sorted(set(keys))
    assert all(w>0 and u in T for w,t,u in row)
    z={(t,u):w for w,t,u in row}
    low,high=(-9,9) if free else (-2,max(4,x+9 if x is not None else 4))
    assert all(low<=t<=high for t,u in keys)
    prev=total=active=0
    for t in range(low-1,high+2):
        y,v,w=image(x,s,t,free)
        assert 0<=prev<=y<=D**2 and abs(v)+abs(w)<=y-prev
        p,q,r,b=(z.get((t,k),0) for k in T)
        total+=p+q+r+b
        assert (total,q-p,b-r)==(2*y,2*v,2*w),(x,s,t)
        assert min(r,b)==0
        prev=y
        active+=bool(v and w)
    assert total==2*D**2
    mean=sum(w*t for w,t,u in row)
    if free:
        assert mean==0
        drift=sum(w*t*t for w,t,u in row)
    else:
        u=-2 if x is None else x
        assert mean>=max(-2,u)*total
        drift=sum(w*max(0,t-4)**2 for w,t,_ in row)-total*max(0,u-4)**2
    assert drift*5<=9*total
    return active,Q(drift,total)


def transitions(r):
    checked={"blank01":check_row(r["blank01"],None,0)}
    laws={}
    for s in T:
        name=f"free01_{s}"
        checked[name]=check_row(r[name],0,s,True)
        p={t:pa(0,s,t)[0]-pa(0,s,t-1)[0] for t in range(-10,11)}
        assert pa(0,s,-10)==(0,0,0) and pa(0,s,10)==(D,0,0)
        assert p[-10]==p[10]==0 and sum(p.values())==D and sum(t*v for t,v in p.items())==0
        assert all(0<=p[t]<=2*P[t+9][0][0] for t in range(-9,10))
        laws[s]=p
    shapes=set()
    for x,s in product(range(-12,14),T):
        assert D*sum(pa(x,s,t)[0]for t in range(x-9,4))>=sum(block(x,s)[::3])
        name="blank01" if x< -11 else f"center01_{4*(x+11)+s:02}"
        if x==13:
            name=f"free01_{s}"
            check_row([(w,t+x,u) for w,t,u in r[name]],x,s)
        else:
            checked_row=check_row(r[name],x,s)
            if x>=-11:
                checked[name]=checked_row
        values=[image(x,s,t+max(0,x)) for t in range(-15,11)]
        assert values[0]==(0,0,0) and values[-2:]==[(D**2,0,0)]*2
        shapes.add(tuple(values[1:-2]))
    assert len(shapes)==88 and set(checked)==set(r)
    for x,s in product((-101,-13,14,101),T):
        row=r["blank01"] if x<0 else [(w,t+x,u) for w,t,u in r[f"free01_{s}"]]
        check_row(row,x,s)
    peak=max(checked,key=lambda n:checked[n][1])
    assert peak=="free01_3" and checked[peak][1]==Q("1.797267253975216958297")
    print("transition types",len(r),"entries",sum(map(len,r.values())),"profiles",len(shapes),
          "joint marks",sum(e[0]for e in checked.values()),"peak",peak,str(checked[peak][1]))
    return laws


def grid(key,prefix,count):
    src=text[key]
    cells=re.findall(r"^def "+prefix+r"_(\d+) : List ℤ :=\s*(\[[^\]]*\])",src,re.M)
    assert [int(i)for i,v in cells]==list(range(count))
    order=re.search(r": List \(List ℤ\) :=\s*\[([^\]]+)\]",src)[1]
    assert [v.strip()for v in order.split(",")]==[f"{prefix}_{i}"for i in range(count)]
    return [read_list(v) for _,v in cells]


def check_join(laws):
    src=text["join"]
    assert f"def joinDen01 : ℤ := {D}\n" in src
    table=read_list(re.search(r"def joinGrid01 : List \(List ℤ\) :=\s*(.*?)\n\ndef",src,re.S)[1])
    assert len(table)==17 and all(len(row)==16 for row in table)
    for d,s,t in product(range(-12,13),T,T):
        # The scalar overlap is the expectation of (d-X)_+ under law s.
        u,sign=modes[t]
        scalar=sum(w*max(d-i,0) for i,w in laws[s].items())
        z=scalar-sign*pa(0,s,d)[u]-D*max(d,0)
        if abs(d)<=8:
            assert table[d+8][4*s+t]==z==table[8-d][4*t+s]
        else:
            assert z==0
    print("join entries",17*16,"outer gap controls",8*16,"denominator",D)


def check_flux():
    table=grid("flux","j01Row",59)
    assert all(len(row)==16 for row in table)
    assert f"def speedInt01 : ℤ := {speed}\n" in text["flux"]
    # Apply U to the right atom first; all three channels use the same shift.
    signals={}
    for t,z in product(T,range(-50,51)):
        y=[0,0,0]
        for k,w in enumerate(C,1):
            a,b=atom(0,t,z+k),atom(0,t,z-k)
            for j in range(3):
                y[j]+=w*(a[j]-b[j])
        signals[t,z]=y
    for d,s,t in product(range(-60,61),T,T):
        v=sum(dot(pa(0,s,d+z),signals[t,z]) for z in range(-50,51))-D*speed
        if d>=0:
            want=table[d][4*s+t] if d<59 else D*speed
        else:
            want=-table[-d][4*t+s] if -d<59 else -D*speed
        assert v==want,(d,s,t)
    for s in T:
        assert sum(dot((D,0,0),signals[s,z]) for z in range(-50,51))==2*D*speed
    print("flux entries",59*16,"signed gap tests",121*16,"denominator",D**2)


def check_skew():
    table=grid("skew","s01Row",101)
    assert [len(row)for row in table]==list(range(100,-1,-1))
    # Assemble H = 4*(P^T Y P + D^2 Z) on the full finite lattice support.
    def p_row(i):
        t,u=divmod(i,3)
        return [(3*(t+j)+v,c) for j,M in enumerate(P,-9)for v,c in enumerate(M[u]) if c]
    H=defaultdict(int)
    for i,j,w in W["Y"]:
        for (r,u),(q,v) in product(p_row(i),p_row(j)):
            H[r,q]+=4*w*u*v
            H[q,r]-=4*w*u*v
    for i,j,w in W["Z"]:
        H[i,j]+=4*D**2*w
        H[j,i]-=4*D**2*w
    H={k:v for k,v in H.items() if v}
    assert all(H[b,a]==-v for (a,b),v in H.items())
    assert all(-12<=i//3<=13 and (i//3!=-12 or i%3==0)for i,j in H)
    atoms=[(None,0)]+list(product(range(-11,14),T))
    def vector(x,s):
        return [z for t in range(-12,14)for z in atom(x,s,t)]
    basis=[vector(*a) for a in atoms]
    for s in T:
        assert not any(vector(14,s))
        assert all(vector(-12,s)[u+36]==basis[0][u+36]for u,v in H)
    for j,right in enumerate(basis):
        out=[0]*len(right)
        for (u,v),w in H.items():
            out[u+36]+=w*right[v+36]
        for i,left in enumerate(basis):
            expected=0 if i==j else (table[i][j-i-1] if i<j else -table[j][i-j-1])
            assert dot(left,out)==expected,(i,j)
    print("skew entries",5050,"oriented tests",101**2,"denominator",D**3)


def contract():
    # The defining expressions are part of the data contract too.
    fragments={
        "join":["| none, none => 0","| some p, none => p.1 * joinDen01",
                "| none, some q => q.1 * joinDen01","if d.natAbs ≤ 8 then",
                "(joinGrid01.getD (d + 8).toNat []).getD (4 * s.val + t.val) 0",
                "max p.1 q.1 * joinDen01 + joinB01 p.2 q.2 (q.1 - p.1)","/ (joinDen01 : ℝ)"],
        "flux":["| none, none => 0","| none, some _ => fluxCap01","| some _, none => -fluxCap01",
                "fluxCap01 : ℤ := speedInt01 * 10^26","if 59 ≤ d then fluxCap01",
                "(j01Grid.getD d.toNat []).getD (4*s.val+t.val) 0",
                "if y < x then -topFlux01 (x-y) t s else topFlux01 (y-x) s t"],
        "skew":["if x-i < -11 then 0","else if 13 < x-i then 101","else 1+4*(x-i+11).toNat+s.val",
                "if 101 ≤ x ∨ 101 ≤ y then 0", "if x < y then (s01Grid.getD x []).getD (y-x-1) 0",
                "if y < x then -((s01Grid.getD y []).getD (x-y-1) 0)"],
        "current":["(speedInt01 : ℝ) / 10^26","(fluxInt01 a b : ℝ) / 10^52",
                   "(correction01 i a b : ℝ) / 10^78","v01 + j01 a b"],
    }
    for key,parts in fragments.items():
        for v in parts:
            assert v in text[key],(key,v)
    return sum(map(len,fragments.values()))


def controls(r):
    def rejects(f):
        try:
            f()
        except AssertionError:
            return
        raise ValueError("undetected mutation")
    # Reverse the first mark without altering the CDF, then change the shift.
    reverse=sorted(((w,t,1-u if u<2 else u) for w,t,u in r["blank01"]),key=lambda z:z[1:])
    rejects(lambda:check_row(reverse,None,0))
    rejects(lambda:check_row([(w,t+12,u) for w,t,u in r["free01_0"]],13,0))
    rejects(lambda:check_row(r["free01_2"],0,3,True))
    print("rejected mutations: sign, shift, channel-2 orientation")


if __name__=="__main__":
    r=rows()
    check_join(transitions(r))
    check_flux()
    check_skew()
    controls(r)
    print("checked definition fragments",contract())
    print("speed",Q(speed,D),"variance",Q(variance,D))
    print("WITNESS reserialized",witness_hash)
    assert all(p.read_bytes()==source[k] for k,p in files.items())
    for k,v in hashes.items():
        print("SHA256",k,v)
    print("PASS: literal data binding only")
