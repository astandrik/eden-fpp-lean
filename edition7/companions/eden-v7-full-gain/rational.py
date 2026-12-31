"""Exact solution in a seven-contact relaxation. Use integer signed weights throughout."""
from pathlib import Path as P
from fractions import Fraction as F
import hashlib,json,math,sys,itertools
assert __debug__ and sys.flags.no_site and sys.flags.isolated and sys.flags.dont_write_bytecode
folder=P(__file__).resolve().parent
b=(folder/'seven.json').read_bytes()
assert hashlib.sha256(b).hexdigest()=='ddaf3f9d0476199993460dd72f654be0660ab0e53ff6ef8426df53850c46016e'
cfg=json.loads(b);p=cfg['weights'];r=cfg['rows'];base=cfg['base']
goal=244709083731903178-base
assert p==[1,2,3,4,5,6,7,8,1,2,3,4] and goal==53393120000 and base==244709030338783178
# Seven active rows, minus change three and plus each rim coefficient equal the radius.
box=[(2,-1),(8,1),(9,1),(10,1),(11,1)]
n=len(p);mat=[[-z for z in row['r']]for row in r]+[[s*int(i==j)for j in range(n)]for i,s in box]
const=[row['a']for row in r]+[0]*5;slopes=[0]*7+[1]*5
def dot(a,b):return sum(i*j for i,j in zip(a,b,strict=True))
def solve(mat,b):
    """Fraction-free elimination over integers, checked backward against the input."""
    m=len(b);assert len(mat)==m
    rows=[list(w)+[k]for w,k in zip(mat,b,strict=True)]
    for k in range(m):
        t=next(i for i in range(k,m)if rows[i][k])
        rows[k],rows[t]=rows[t],rows[k];line=rows[k]
        for i in range(k+1,m):
            if rows[i][k]:
                v=rows[i]
                z=[line[k]*x-v[k]*y for x,y in zip(v,line,strict=True)]
                g=math.gcd(*z);rows[i]=[c//g for c in z]
    x=[0]*m
    for j in range(m-1,-1,-1):
        x[j]=F(rows[j][-1]-dot(x,rows[j][:-1]),rows[j][j])
    assert [dot(row,x)for row in mat]==b
    return x
z=solve(list(zip(*mat,strict=True)),p)
assert all(t>0 for t in z)
b0=dot(z,const);b1=dot(z,slopes)
T=(goal-b0)/b1
u,v=solve(mat,const),solve(mat,slopes)
def primal(R):
    y=[t+R*a for t,a in zip(u,v,strict=True)]
    assert max(map(abs,y))==R
    assert all(row['a']+dot(y,row['r'])>=0 for row in r)
    assert dot(y,p)==b0+b1*R
    return y
def certificate():
    A=10**12;g=dot(p,primal(A))
    assert g<goal and dot(p,primal(T))==goal and b1>0
    D=math.lcm(*[a.denominator for a in z])
    out={k:str(x)for k,x in [('B0',b0),('B1',b1),('optimum_at_box',g),('radius',T)]}
    out.update(dualDen=D,mul=[int(a*D)for a in z],intercept=int(b0*D),slope=int(b1*D),gain=goal,box=A,
        radius_floor=math.floor(T),radius_ceil=math.ceil(T),optimum_floor=math.floor(g),
        primal_radius=list(map(str,primal(T))),primal_box=list(map(str,primal(A))))
    return out
if __name__=='__main__':
    c=certificate()
    print('gain',goal,'integer upper (box)',c['optimum_floor'],'radius real',float(T),'ceil',math.ceil(T))
    print('slope',float(b1),'den digits',len(str(c['dualDen'])))
    print('dual last 5',[float(a)for a in z[-5:]])
    output=folder/'limit.json'
    result=json.dumps(c,sort_keys=True,separators=(',',':'))+'\n'
    if output.exists():assert output.read_text()==result
    else:
        with output.open('x')as f:f.write(result)

