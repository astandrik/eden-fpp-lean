"""Pinned literal input, distinct integer operator construction. No code from source is run."""
import ast
import hashlib
import json
from collections import Counter, defaultdict
from fractions import Fraction as Q
from functools import lru_cache
from pathlib import Path
import sys

if not (__debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode):
    raise SystemExit("Use python3.12 -IB, without -O")
HERE = Path(__file__).resolve().parent
SRC = HERE.parents[1]/"source"
PINS = {
    'README.md': '36ae9b5d5d77ec4f8673fa7fabfbdbb7997b0ee83183166e4f851b6f44a0f9cb',
    'run.py': 'b0bcdef1981463f718f689ec3f0ae1110fa63c9ea22d53a685cafc3ff7cde433',
    'claim.json': '24d44947494c0f008174cb796922cb07c121e2629b617e4168b5c84776940576',
}
EXPECTED = Q(400137598881,10**12)
D=10**32
D2=D*D
D6=D**6
LEVELS=range(-58,34)
BITS=(0,1)
SIGNS=(-1,1)
INPUT=tuple((x,s) for x in LEVELS for s in SIGNS)
DEPTHS=tuple((d,m,n) for d in range(28) for m in BITS for n in BITS if d or m<=n)
assert len(INPUT)==184 and len(DEPTHS)==111

def load():
    raw={}
    for k,pin in PINS.items():
        f=SRC/k
        assert f.resolve()==f and f.is_file()
        raw[k]=f.read_bytes()
        assert hashlib.sha256(raw[k]).hexdigest()==pin
    assert Q(json.loads(raw['claim.json'])['interval'][0])==EXPECTED
    wanted={'D','RADIUS','DEPTH','SITE','Y_INDEX','Z_INDEX','SCALAR','CROSS','AUX',
            'SHIFT','SITE_CORRECTION','Y','Z','TAGS'}
    vals={}
    def literal(x):
        if isinstance(x,ast.Constant) and type(x.value) is int:
            return x.value
        if isinstance(x,ast.UnaryOp) and isinstance(x.op,ast.USub):
            y=literal(x.operand)
            assert type(y) is int
            return -y
        if isinstance(x,(ast.List,ast.Tuple)):
            return tuple(literal(y) for y in x.elts)
        raise ValueError(ast.dump(x))
    for node in ast.parse(raw['run.py'],filename='literal data only').body:
        if not isinstance(node,ast.Assign) or len(node.targets)!=1: continue
        t=node.targets[0]
        if not isinstance(t,ast.Name) or t.id not in wanted: continue
        assert t.id not in vals
        if t.id=='D':
            exp=node.value
            assert isinstance(exp,ast.BinOp) and isinstance(exp.op,ast.Pow)
            assert literal(exp.left)==10 and literal(exp.right)==32
            vals[t.id]=D
        else: vals[t.id]=literal(node.value)
    assert set(vals)==wanted
    assert (vals['DEPTH'],vals['RADIUS'],vals['TAGS'])==(1,9,SIGNS)
    return vals

W=load()
P=W['SCALAR']; B=W['CROSS']; A=W['AUX']; SHIFT=W['SHIFT']
assert tuple(map(len,(P,B,A,SHIFT)))==(10,19,10,9)
assert min(P)>0 and P[0]+2*sum(P[1:])==D
assert B[0]==B[-1]==A[-1]==0 and abs(sum(B))<=D
assert all(len(W[k])==2 for k in ('SITE_CORRECTION','Y','Z'))
for label,lo,hi in (('SITE',-6,11),('Y_INDEX',-8,15),('Z_INDEX',-8,15)):
    c=W[label]
    assert c==tuple(sorted(set(c))) and lo<=min(c) and max(c)<=hi
def lag(j,out,inp):
    if abs(j)>9: return 0
    if out==inp: return (P,A)[out][abs(j)]
    if out==0: return B[9+j]
    return B[9-j]
for a in BITS:
    for b in BITS:
        for j in range(-11,12):
            assert lag(j,a,b)==lag(-j,b,a)
def expand(coords,entries,sgn):
    # Direct triangular index, not enumeration of ordered combinations.
    length=len(coords)
    diag=int(sgn==1)
    assert len(entries)==length*(length+2*diag-1)//2
    out={}
    for i,t in enumerate(coords):
        for j,u in enumerate(coords):
            a,b=sorted((i,j))
            if a==b and not diag: continue
            idx=a*(2*length-a+2*diag-1)//2 + b-a-1+diag
            z=entries[idx]*(sgn if j<i else 1)
            if z: out[t,u]=z
    assert all(out[u,t]==sgn*w for (t,u),w in out.items())
    assert len(out)>=sum(int(v!=0) for v in entries)
    return out
SITE,Y,Z=(
    tuple(expand(W[key],entries,sgn)for entries in W[table])
    for key,table,sgn in [('SITE','SITE_CORRECTION',1),('Y_INDEX','Y',-1),('Z_INDEX','Z',-1)])
VN=sum((i+1)*z for i,z in enumerate(SHIFT))
SN=sum(j*j*P[abs(j)] for j in range(-9,10))
assert VN>0
def law(y,c,x,s):
    # Integer signal D P atom, by the scalar cumulative distribution plus one marked tap.
    if x is None:
        return (D,sum(B))[c]
    return sum(lag(j,c,0) for j in range(max(x-y,-9),10))+s*lag(x-y,c,1)
def cone():
    g0={}
    for s in SIGNS:
        vec=[law(t,0,0,s)for t in range(-13,15)]
        jump=[b-a for a,b in zip(vec,vec[1:])]
        assert vec[0]==0 and vec[-1]==D and min(jump)>=0
        assert sum(jump[t+12]for t in range(-9,10))==D
        assert all(jump[t+12]==0 for t in (-12,-11,-10,10,11,12,13,14))
        g0[s]=min(jump[t+12]for t in range(-9,10))
    inputs=((None,0),)+tuple((t,s)for t in range(-13,17) for s in SIGNS)
    low=Counter()
    for m in BITS:
        blank=None
        for x,s in inputs:
            z={i:law(i//2,i%2,x,s)for i in range(-8,16)}
            g={i:D*q if i>=0 and i%2==0 else 0 for i,q in z.items()}
            for (i,j),w in SITE[m].items():
                g[i]+=w*z[j]
            if x is None:
                blank=g
                assert all(g[i]==D2*int(i%2==0) for i in range(12,16))
            if x==-13: assert g==blank
            if x==16: assert all(g[i]==0 for i in range(-8,14))
            for t in range(-3,7):
                slack=g[2*t]-g[2*t-2]-abs(g[2*t+1])
                assert slack>=0
                low['cone']+=1
                low['cone_tight']+=int(slack==0)
            attach=sum((D2*int(i%2==0)-blank[i])*z[i]for i in range(-6,12))
            assert attach>=0
            low['attach']+=1
            low['attach_tight']+=int(attach==0)
    assert low['cone']==1220 and low['attach']==122
    return {**low,'min_active_jumps_at_D':g0,'beta_numerator':sum(B)}

def sources(profile):
    """Reconstruct all arrows in actual occupied sets; duplicate arrivals keep multiplicity."""
    lo=min(h for h,m in profile)-3
    hi=max(h for h,m in profile)+2
    levels=set(range(lo,hi+1))
    sites=[set(range(lo,h+1)) - ({h-1} if m else set()) for h,m in profile]
    for j,(h,m) in enumerate(profile):
        for x in sorted(levels-sites[j]):
            # Every missing site at the left end is excluded by construction.
            assert x>=h-1
            occupied=sites[j]|{x}
            leader=max(occupied)
            occupied.update(range(lo,leader-1))
            new=leader,int(leader-1 not in occupied)
            assert occupied==set(range(lo,leader+1))-({leader-1} if new[1] else set())
            for q,y in ((j,x-1),(j,x+1),(j-1,x),(j+1,x)):
                if 0<=q<len(profile) and y in sites[q]:
                    yield j,q,x,new

def transitions(target,other):
    profile=(target,) if other is None else (target,other)
    H,V=Counter(),Counter()
    for j,q,x,new in sources(profile):
        if j==0: (H if q==0 else V)[new]+=1
    h,m=target
    assert H==Counter({(h+1,0):1,(h,0):2*m})
    return H,V

def compact(flat):
    out=defaultdict(dict)
    for (r,c),v in flat.items():
        if v:out[r][c]=v
    return dict(out)
def transpose(M):
    out=defaultdict(dict)
    for r,row in M.items():
        for c,v in row.items():out[c][r]=v
    return dict(out)
def support(M):
    pos={r//2 for r in M}
    pos.update(c//2 for row in M.values() for c in row)
    return (min(pos),max(pos)) if pos else (0,0)
def shift_matrix(out,delta,base,factor):
    for (r,c),v in base.items():
        out[r+2*delta,c+2*delta]+=v*factor
def channels(i,j=None,mutation=''):
    # Rhat = D^2 (2H + 4V + 4Y - [U,K]) in absolute coordinates.
    h,m=i
    H,V=transitions(i,j)
    raw=defaultdict(int)
    for cnt,factor in ((H,2),(V,4)):
        for (u,b),n in cnt.items():
            if mutation=='one_hole_arrow' and factor==2 and u==h: n=1
            z=n*D*factor
            for a in range(h,u):
                raw[2*a,2*a]+=D*z
            shift_matrix(raw,h,SITE[m],z)
            shift_matrix(raw,u,SITE[b],-z)
    shift_matrix(raw,h,Y[m],(-4 if mutation=='flip_Y' else 4)*D)
    # [U,J] across the scalar cut. [U,A] = U A + (U A)^T for the correction.
    for k,w in enumerate(SHIFT,1):
        coeff=w if mutation=='flip_N' else -w
        for t in range(h-k,h):
            r=2*t; c=2*(t+k)
            raw[r,c]+=coeff*D
            raw[c,r]+=coeff*D
        for (a,b),z in SITE[m].items():
            r=2*h+a; c=2*h+b
            delta=coeff*z
            raw[r-2*k,c]+=delta
            raw[c,r-2*k]+=delta
            raw[r+2*k,c]-=delta
            raw[c,r+2*k]-=delta
    M=compact(raw)
    lo,hi=support(M)
    assert lo>=h-12 and hi<=max(h+14,(j[0]+5) if j is not None else h+14)
    # Symmetric part consists of the move differences and commutator only.
    if not mutation:
        for (r,c),v in raw.items():
            assert v-raw.get((c,r),0)==8*D*Y[m].get((r-2*h,c-2*h),0)
    return M

@lru_cache(maxsize=480)
def p_row(i):
    t,u=divmod(i,2)
    return tuple((2*(t+j)+v,w)for j in range(-9,10)for v in BITS if (w:=lag(j,u,v)))
def right_p(M):
    out={}
    for i,row in M.items():
        line={}
        visit=line.get
        for j,z in row.items():
            for k,w in p_row(j):
                line[k]=visit(k,0)+w*z
        line={k:q for k,q in line.items()if q}
        if line:out[i]=line
    return out
def right_k(M,state):
    h,m=state
    # The only nonlocal K entries are the scalar cutoff. No truncation.
    offsets=[(2*h+i,2*h+j,w) for (i,j),w in SITE[m].items()]
    out={}
    for i,row in M.items():
        line={j:D*v for j,v in row.items()if j>=2*h and j%2==0}
        for j,k,w in offsets:
            if j in row: line[k]=line.get(k,0)+w*row[j]
        line={k:q for k,q in line.items()if q}
        if line:out[i]=line
    return out

def face(i,j=None,mutation=''):
    h,m=i
    # P R P via two right multiplications. No separate reads of column atoms.
    M=right_p(transpose(right_p(transpose(channels(i,j,mutation)))))
    factor=(-4 if mutation=='flip_Z' else 4)*D**3
    for (u,v),z in Z[m].items():
        line=M.setdefault(u+2*h,{})
        c=v+2*h
        line[c]=line.get(c,0)+z*factor
    if j is None:
        # D^4 E_i(.,e), only scalar coordinates of e are nonzero.
        return {k:sum(v for y,v in row.items() if y%2==0) for k,row in M.items()}
    return right_p(right_k(M,j))
def pair(d,m,n,mutation=''):
    states=((-d,m),(0,n))
    A0=face(*states,mutation=mutation)
    B0=face(states[1],states[0],mutation=mutation)
    if d<=27:
        assert all(-57<=l<=u<=32 for l,u in map(support,(A0,B0)))
    for i,row in B0.items():
        for j,v in row.items():
            line=A0.setdefault(j,{})
            line[i]=line.get(i,0)+v
    return {i:{k:v for k,v in row.items() if v}for i,row in A0.items() if any(row.values())}
