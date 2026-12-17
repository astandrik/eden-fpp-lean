"""Inputs to the independent upper check. The submitted Python is only data.
No import, eval, execution or bytecode from the submitted checker is used.
"""
from fractions import Fraction as Q
from hashlib import sha256
from itertools import combinations,product
import ast,json,sys
assert __debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode
D=10**12
B=10**13
C=10**28
M=10**27
A=36*10**15
unit=6*B**2*C*D**5
scale4=A*B**3*D**5
assert scale4==6*unit and A*B==36*C
claim='0.409916939894'
source_sha={'README.md':'36ae9b5d5d77ec4f8673fa7fabfbdbb7997b0ee83183166e4f851b6f44a0f9cb',
            'claim.json':'24d44947494c0f008174cb796922cb07c121e2629b617e4168b5c84776940576',
            'run.py':'b0bcdef1981463f718f689ec3f0ae1110fa63c9ea22d53a685cafc3ff7cde433'}

def checked_file(path, size, digest):
    if not path.is_file() or path.is_symlink() or path.stat().st_size != size:
        raise ValueError('missing, symlinked or wrong-size file: ' + path.name)
    data = path.read_bytes()
    if sha256(data).hexdigest() != digest:
        raise ValueError('wrong SHA-256: ' + path.name)
    return data

def literal(node):
    if isinstance(node,ast.Constant) and type(node.value)is int:return node.value
    if isinstance(node,ast.List):return [literal(x)for x in node.elts]
    if isinstance(node,ast.UnaryOp)and isinstance(node.op,ast.USub)and isinstance(node.operand,ast.Constant):
        assert type(node.operand.value)is int
        return -node.operand.value
    raise ValueError(('not an integer list',type(node).__name__))

def unpack(src):
    # Parse the very same bytes that were hashed. The supplied directory never
    # enters Python's import path. Only integer constants and lists are allowed.
    if not src.is_dir() or src.is_symlink():
        raise ValueError('supply a local directory with the three original files')
    sizes = {'README.md': 47137, 'claim.json': 51, 'run.py': 181612}
    raw = {n:checked_file(src/n, sizes[n], sig) for n,sig in source_sha.items()}
    d = json.loads(raw['claim.json'])
    assert d['interval'][1]==claim and len(d['interval'])==2
    labels=['TRANSFERS','OFFSET','KERNEL','ROWS','SKEW_Y','SKEW_Z','COEFFICIENTS']
    forms=ast.parse(raw['run.py'])
    out={}
    for n in forms.body:
        if isinstance(n,ast.Assign) and len(n.targets)==1 and isinstance(n.targets[0],ast.Name):
            k=n.targets[0].id
            if k in labels:
                assert k not in out
                out[k]=literal(n.value)
    assert list(out)==labels
    return [out[k]for k in labels]

SLOTS=[-9,-6,-3,0,3,6,7,8,9,10,11,12,15,18]
SKEW=[-12,-9,-6,-3,0,3,6,7,8,9,10,11,12,13,14,15,18,21,24]
SHORT=[3,6,7,8,9,10,11,12,13,14,15,18]
RAW=[-21,*range(-18,33)]
YPAIRS=[(i,j)for i,j in combinations(SKEW,2)if i<=14 or i%3 or j%3]
ZPAIRS=list(combinations(SHORT,2))
assert len(YPAIRS)==165 and len(ZPAIRS)==66
marks=[(1,1),(-1,1),(0,-2)]

def validate():
    assert len(P)==15 and all(len(t)==3 and all(len(r)==3 for r in t)for t in P)
    assert len(K)==len(y)==len(z)==len(R)==8
    assert all(len(a)==14 and all(len(r)==14 for r in a)for a in K)
    assert len(c)==8 and len(beta)==3 and beta[0]==0
    assert all(abs(beta[i])<=i*D for i in range(3))
    assert [v[0]for v in colors]==[D]*3 and all(abs(v)<=4*D for col in colors for v in col)
    assert all(len(xs)==165 for xs in y) and all(len(xs)==66 for xs in z)
    for q in R:
        assert len(set((i,j)for i,j,w in q))==len(q) and all(0<=i<j<52 and w!=0 and abs(w)<=M for i,j,w in q)
    assert sum(map(len,R))==2215 and 2*sum(abs(x)for q in R for i,j,x in q)<=4000*M
    for j,t in enumerate(P):
        for u in range(3):
            for v in range(3):
                assert abs(t[u][v])<=10*D and t[u][v]==P[14-j][v][u]
                if j in [0,14] and (u or v):assert t[u][v]==0
        assert t[0][0]>=0
    assert sum(t[0][0] for t in P)==D and sum((j-7)*t[0][0]for j,t in enumerate(P))==0
    for k in K:
        assert all(k[i][j]==k[j][i] and abs(k[i][j])<=10*B for i,j in product(range(14),repeat=2))
    assert max(abs(v)for family in [y,z]for row in family for v in row)<=10*B
    assert max(map(abs,c))<=20*C
    assert all(abs(x)<=D for row in P for m in row for x in m)
    assert all(abs(u)<=10**30 for u in shifts)
    assert max(abs(u)for row in K for a in row for u in a)<=10**14
    assert sum(shifts[k]*(k+1)for k in range(8))==36*VNUM and VNUM>0
    assert VNUM==24395186016480318590202839368
    assert Q(C,VNUM)<Q(claim) and Q(C,VNUM)>Q(claim)-Q(1,10**12)

def skew_dict(data,pairs):
    out={}
    for ij,v in zip(pairs,data,strict=True):
        i,j=ij
        if v:out[i,j],out[j,i]=v,-v
    return out

def mass_forms():
    # Sparse rows of 6D times M. The first coordinate is an early scalar aggregate.
    out=[{-21:6*D}]
    for t in range(-6,11):
        for a,b in marks:
            z0=2*D+3*a*beta[1]+b*beta[2]
            out.append({3*t-3:-z0,3*t:z0,3*t+1:3*a*D,3*t+2:b*D})
    assert len(out)==52 and all(j in RAW for row in out for j in row)
    return out

def combine_R(v):
    # 4 λ B² D² [ Z / B + (6 D M)ᵀ R (6 D M) / (144 D² S) ].
    scale=A*B**2//(36*M)
    assert scale==10**14 and scale*36*M==A*B**2
    out={key:4*A*B*D**2*t for key,t in Z[v].items()}
    for p,q,w in R[v]:
        for i,x in mass[p].items():
            for j,y in mass[q].items():
                h=scale*x*y*w
                out[i,j]=out.get((i,j),0)+h
                out[j,i]=out.get((j,i),0)-h
    result={k:z for k,z in out.items()if z}
    assert all(result[j,i]==-a for (i,j),a in result.items())
    return result

def load(src):
    global R,beta,P,K,y,z,c,colors,Y,Z,VNUM,shifts,mass,omega
    if 'R' in globals():
        raise RuntimeError('one immutable witness per process')
    R,beta,P,K,y,z,c=unpack(src)
    colors=[(D,D*i-beta[1],D*j-beta[2]) for i,j in marks]
    Y=[skew_dict(t,YPAIRS)for t in y]
    Z=[skew_dict(t,ZPAIRS)for t in z]
    VNUM=sum(i*w for i,w in enumerate(c,1))
    shifts=[36*x for x in c]
    validate()
    mass=mass_forms()
    omega=[combine_R(u)for u in range(8)]
    assert max(abs(x) for row in omega for x in row.values()) <= 10**67
