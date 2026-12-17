"""Upper witness numerical check with scalar integer matrix actions only.
One Python process, one CPU. No input program execution and no digit packing.
Rows are kept in absolute coordinates relative to the target leader.
"""
from collections import defaultdict
from itertools import product
from functools import lru_cache
from hashlib import sha256
from fractions import Fraction
import sys,time
assert __debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode
import upper_inputs as a
from upper_inputs import D,B,C,M,P,K,Y,Z,R,SLOTS,RAW,c,beta,colors,marks,unit,scale4,claim

def add_to(dst,src,scale):
    for key,val in src.items():dst[key]+=scale*val
def clean(d):return {k:x for k,x in d.items()if x}
def rows_of(d):
    out=defaultdict(list)
    for (i,j),z in d.items():
        if z:out[i].append((j,z))
    return [(i,tuple(values)) for i,values in sorted(out.items())]
def eval_rows(rows,f):
    z={}
    for i,pairs in rows:
        v=0
        for j,x in pairs:
            u=f.get(j)
            if u:v+=x*u
        if v:z[i]=v
    return z
def cells(m):
    return (0,)+tuple(-k for k in (1,2,3)if not m&(1<<(k-1)))
masks=list(map(cells,range(8)))
def update(m,x):
    occupied=set(masks[m])|{x}
    h=max(occupied)
    return h,sum(1<<(k-1)for k in (1,2,3)if h-k not in occupied)
@lru_cache(maxsize=96)
def clipped_site(h,m,top):
    assert top>=h+6
    q={(x+3*h,y+3*h):K[m][i][j]for i,x in enumerate(SLOTS)for j,y in enumerate(SLOTS)if K[m][i][j]}
    for t in range(h+7,top+1):q[3*t,3*t]=B
    return q
@lru_cache(maxsize=300)
def change(m,x):
    h,j=update(m,x)
    if (h,j)==(0,m):return {}
    q=defaultdict(int,clipped_site(0,m,h+6))
    add_to(q,clipped_site(h,j,h+6),-1)
    return clean(q)
def comm(m):
    # N = UK + (UK)^t. Compute a larger frame and insist no entries remain outside the advertised support.
    block=clipped_site(0,m,40); z=defaultdict(int)
    for (i,j),s in block.items():
        for k,weight in enumerate(c,1):
            for x,sign in [(i-3*k,1),(i+3*k,-1)]:
                if -26<=x//3<=30 and -26<=j//3<=30:
                    z[x,j]+=sign*s*weight
                    z[j,x]+=sign*s*weight
    z=clean(z)
    assert all(-11<=i//3<=14 and -11<=j//3<=14 and z[j,i]==w for (i,j),w in z.items())
    return z
def fixed(m):
    # Source Q (without transpose), in units BC. This acts directly on the second field.
    z=defaultdict(int)
    for pos in masks[m]:
        for x in (pos-1,pos+1):add_to(z,change(m,x),2*C)
    add_to(z,Y[m],4*C)
    add_to(z,comm(m),-1)
    return clean(z)
FIXED=list(map(fixed,range(8)))
def qmatrix(g,u,v):
    z=defaultdict(int,FIXED[u])
    for j in masks[v]:add_to(z,change(u,g+j),4*C)
    z=clean(z)
    assert all(-11<=k//3<=max(14,g+6) for pair in z for k in pair)
    return rows_of(z)
def lag(x):return x+7
def pa(x,s,t,i):
    # D² (P atom)(t,i). The scalar jump affects the cumulative lag.
    j=t-x
    if j< -7:return 0
    scalar=D*sum(m[i][0]for m in P[:max(0,min(15,j+8))])
    if j>7:return scalar
    return scalar+sum(z*w for z,w in zip(P[lag(j)][i][1:],colors[s][1:]))
# A matrix column of P sends input (t,c) to output (t+j,i). Use rows relative to the row leader.
TAPS=tuple(tuple((3*j+i-c0,m[i][c0])for j,m in enumerate(P,-7)for i in range(3)if m[i][c0])for c0 in range(3))
def apply_P(inp):
    out=defaultdict(int)
    for key,v in inp.items():
        for shift,w in TAPS[key%3]:
            out[key+shift]+=v*w
    return clean(out)
def bare_mass(tail,i):
    return sum(c0*tail.get(j,0)for j,c0 in a.mass[i].items())
def label_check():
    assert all(sum(v[k]for v in marks)==0 for k in (0,1))
    assert sum(x*y for x,y in marks)==0
    assert [sum(v[k]**2 for v in marks)for k in (0,1)]==[2,6]
    num=zero=0;mini=None
    for s in range(3):
        positive=[pa(0,s,t,0)for t in range(-8,9)]
        assert positive==sorted(positive)and positive[0]==0 and positive[-1]==D**2
        for x in range(-11,16):
            f=[pa(x,s,k//3,k%3)for k in SLOTS]
            for u in range(8):
                g={k:sum(aa*bb for aa,bb in zip(f,row,strict=True))for k,row in zip(SLOTS,K[u],strict=True)}
                g[21]=B*pa(x,s,7,0)
                prev=0
                for t in range(-3,8):
                    jump=g.get(3*t,0)-prev
                    prev+=jump
                    assert jump>=0
                    masses=[2*D*jump+3*a0*(D*g.get(3*t+1,0)+beta[1]*jump)+
                            b0*(D*g.get(3*t+2,0)+beta[2]*jump)for a0,b0 in marks]
                    assert sum(masses)==6*D*jump and min(masses)>=0,(s,x,u,t,jump,masses)
                    for z0 in masses:
                        num+=1
                        if not z0:zero+=1
                        elif mini is None or z0<mini:mini=z0
    assert num==27*3*8*11*3
    assert [sum(P[k][i][0]for k in range(15))for i in range(3)] [0]==D
    assert min(2*D+3*x*beta[1]+y*beta[2]for x,y in marks)>=0
    return dict(checks=num,zeros=zero,min_positive=mini)
atom_pairs=tuple(product(range(-19,49),range(3)))
assert len(atom_pairs)==204
def row_fields(u):
    # Atoms have scalar step plus marks at one coordinate only. Evaluate right exterior images
    # through K and P first, on a frame strictly wider than any read in both orientations.
    result=[]
    for x,s in atom_pairs:
        f=[pa(x,s,j//3,j%3)for j in SLOTS]
        g={j:sum(w*v for w,v in zip(row,f,strict=True))for j,row in zip(SLOTS,K[u])}
        for t in range(7,73):g[3*t]=B*pa(x,s,t,0)
        g=clean(g)
        pg=apply_P(g)
        assert all(k//3>=-10 for k in pg)
        assert all(k//3>=-3 for k in g)
        result.append((g,pg))
    return result
def shift_window(vec,k,lo,hi):
    return {i+k:v for i,v in vec.items()if lo<=i+k<=hi}
def mass_input(x,s):
    if x<=-7:return 0
    if x>10:return None
    return 1+3*(x+6)+s
def basis_atom(x,s):
    out={j:D for j in RAW if not j%3 and j//3>=x}
    for i in (1,2):
        if 3*x+i in RAW:out[3*x+i]=colors[s][i]
    return out
def masses_check():
    for x,s in atom_pairs:
        a0=basis_atom(x,s);tag=mass_input(x,s)
        assert all(bare_mass(a0,i)==(6*D*D if tag==i else 0)for i in range(52))
    return 204*52
def mass_op(u):
    Ridx=defaultdict(dict)
    for i,j,w in R[u]:
        Ridx[i][j]=w
        Ridx[j][i]=-w
    return [[(j,w)for j,w in row.items()]for row in (Ridx[i]for i in range(52))]
massops=list(map(mass_op,range(8)))
zops=[rows_of(z)for z in Z]
def charges(u,g):
    # 6D M(g) at scale B D². All rows are nonnegative and total mass <= 1.
    agg=[bare_mass(g,i)for i in range(52)]
    assert min(agg)>=0 and sum(agg)<=6*B*D**3
    result=[]
    for row in massops[u]:
        t=0
        for j,w in row:
            if agg[j]:t+=w*agg[j]
        result.append(t*(B*C*D**2//M))
    assert (B*C*D**2)%M==0
    return result

@lru_cache(maxsize=64)
def neighbor(g,v):
    vals={};groups=[]
    data=images[v]
    for atom,(t,p) in enumerate(data):
        # t=K_v P b and p=P K_v P b. Relative-to-neighbor reads include
        # all indices needed by the transposed signed-gap evaluation.
        direct=shift_window(t,3*g,-21,32)
        dual=shift_window(p,3*g,-33,3*max(14,g+6)+2)
        shape=tuple(sorted(direct.items())),tuple(sorted(dual.items()))
        if shape not in vals:
            vals[shape]=len(groups)
            groups.append((direct,dual,[]))
        groups[vals[shape]][2].append(atom)
    return groups
def left_cost(u,g,qr,x,y):
    # A single orientation, no transposition of the variable operator.
    Qy=eval_rows(qr,y)
    pt=apply_P(Qy)
    aux=eval_rows(zops[u],x)
    for j in pt:pt[j]*=6
    for j,v in aux.items():pt[j]=pt.get(j,0)+24*C*D**2*v
    charge=charges(u,x)
    assert all(-18<=j//3<=max(21,g+13)for j in pt)
    # Pair scalar suffixes against the step and the two signed one-level marks.
    out=[0]*204
    total=0
    for t in range(48,-20,-1):
        total+=D*pt.get(3*t,0)
        a1=pt.get(3*t+1,0);a2=pt.get(3*t+2,0)
        common=total-beta[1]*a1-beta[2]*a2
        ix=(t+19)*3
        if t<=-7:
            common+=charge[0]
        elif t<=10:
            base=1+3*(t+6)
            out[ix]=charge[base]
            out[ix+1]=charge[base+1]
            out[ix+2]=charge[base+2]
        out[ix]+=common+D*(a1+a2)
        out[ix+1]+=common+D*(a2-a1)
        out[ix+2]+=common-2*D*a2
    return tuple(out)
def face(u,v,g):
    qr=qmatrix(g,u,v)
    rows=[None]*204
    for direct,dual,members in neighbor(g,v):
        case=left_cost(u,g,qr,direct,dual)
        for y in members:rows[y]=case
    assert len(rows)==204 and all(len(t)==204 for t in rows)
    # Both represented blanks agree, and top exterior 48 has zero contribution.
    assert rows[0]==rows[1]==rows[2]and not any(rows[-1]+rows[-2]+rows[-3])
    assert all(r[0]==r[1]==r[2]and not any(r[-3:])for r in rows)
    return rows
def contact(d,u,v):
    x=face(u,v,d)
    y=face(v,u,-d)
    return x,y
def combine(ab):
    left,right=ab
    for i,L in enumerate(left):
        yield [z+row[i] for z,row in zip(L,right,strict=True)]
def conditions():
    a.validate()
    count=label_check()
    assert unit==6*10**114 and scale4==6*unit and 10**21*unit<2**510
    assert 300*1800*(4480+4480+760+89600)*450*140*1800<10**19
    assert 4*300*4*190*4+4000+10**19<10**21
    # The coarser 512-bit bound alone does not prove compatibility with
    # the 448-bit re-encoding. Use sharper, directly checked row sums.
    assert max(sum(abs(w)for p in P for w in p[i])for i in range(3))<=2*D
    assert max(sum(map(abs,row))for matrix in K for row in matrix)<=5*B
    assert sum(map(abs,c))<=3*C
    # U <=6, H<=8*2*5, V<=4*2*5, N<=2*6*5.
    oneface=300*8*(160+160+760+60)*2*5*8+4*300*4*190*4+4000
    assert 2*oneface*scale4<2**447
    return dict(cone=count,masses=masses_check(),budget=unit,upper=str(Fraction(C,a.VNUM)))
def warm():
    global images
    images=[row_fields(v)for v in range(8)]
    return sum(len(rows)for rows in images)
def units(g):
    return [(u,v) for u in range(8)for v in range(8)
            if (g==0 and u<=v) or 1<=g<=18 or(g==19 and u==0)]
def scan(d,u,v,checksum,alt=False):
    blocks=contact(d,u,v)
    if d==0 and u==v:assert blocks[0]==blocks[1]
    lo=None;high=0;addr=None;zero=0;negative=0;absface=0
    # Digest records each combined unscaled integer divided by the common
    # denominator unit, ordered by higher atom first, then lower atom.
    for stage in blocks:
        top=max(max(x)for x in stage)
        bottom=min(min(x)for x in stage)
        absface=max(absface,top,-bottom)
    assert absface<unit*10**21
    for j,vals in enumerate(combine(blocks)):
        zero+=vals.count(0)
        best=min(vals)
        if best<0:
            i=vals.index(best)
            raise AssertionError(('NEGATIVE',d,u,v,atom_pairs[i],atom_pairs[j],best))
        if not best:
            best=min((x for x in vals if x),default=None)
        if best is not None and (lo is None or best<lo):
            lo=best;addr=[d,u,v,*atom_pairs[vals.index(best)],*atom_pairs[j]]
        high=max(high,max(vals))
        assert 6*high<2**447
        checksum.update(b''.join(val.to_bytes(64,'little',signed=False)for val in vals))
    return dict(masks=[u,v],count=204**2,zero=zero,min_positive=lo,min_at=addr,
                max_positive=high,absface=absface)
def run_gap(d):
    t=time.perf_counter();cpu=time.process_time();k=sha256()
    blocks=[]
    for u,v in units(d):
        blocks.append(scan(d,u,v,k))
    lo=min((p['min_positive'],p['min_at'])for p in blocks if p['min_positive'] is not None)
    receipt=dict(gap=d,cases=len(blocks),min_positive=lo[0],min_at=lo[1],
        max_positive=max(p['max_positive']for p in blocks),
        absface=max(p['absface']for p in blocks),count=sum(p['count']for p in blocks),
        zero=sum(p['zero']for p in blocks),sha256=k.hexdigest(),blocks=blocks,
        seconds=round(time.perf_counter()-t,6),cpu=round(time.process_time()-cpu,6))
    return receipt
