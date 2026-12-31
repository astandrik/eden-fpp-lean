"""Read the six-bin program as data. Verify the shared payment table
by direct integer convolution and exhibit a reversal for separate terms."""
from pathlib import Path
import ast,base64,hashlib,json,lzma,sys,zipfile
from fractions import Fraction as F
from functools import cache
from itertools import product
from collections import defaultdict
assert __debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode
ROOT=Path(__file__).resolve().parent
def sha(b):return hashlib.sha256(b).hexdigest()
def read_program(path):
    allowed={'f0a7d18511ea2aa213d24cef3eff61e9e45ad7f8e4a7c1414b19c186b62ff0ac',
        'b9515feeab267c2197507d1bcb4fc9caa43d458bf7f303ff12e2049e49f56923'}
    blob=path.read_bytes()
    assert sha(blob) in allowed
    from io import BytesIO
    with zipfile.ZipFile(BytesIO(blob))as z:source=z.read('evidence/eden-fpp-time-constant-z2/astandrik-15/run.py')
    assert sha(source)=='dd6d59335f3523f9ce95a0c9182e4e99518c512216adb84faf24d76d62541e37'
    lit,=[s.value for s in ast.parse(source).body if isinstance(s,ast.Assign)and len(s.targets)==1
        and isinstance(s.targets[0],ast.Name) and s.targets[0].id=='CERT_B64']
    assert isinstance(lit,ast.Constant)and isinstance(lit.value,str)
    raw=lzma.decompress(base64.b64decode(''.join(lit.value.split()),validate=True),memlimit=96*2**20)
    assert len(raw)==742720
    return json.loads(raw)
def read_lean(path):
    z=path.read_bytes()
    assert sha(z)=='a9f3e51a55918e56a6094dbeba3cfcffe332d4c50378d6c568b6c444e7ec7c02'
    q=ast.literal_eval(z.decode().split('def gainTab : List (List ℕ) :=\n')[1].splitlines()[0].strip())
    assert len(q)==4 and all(len(row)==104 for row in q)
    return q
def apply(path,lean):
    data=read_program(path)
    D=10**26;K=2**60; H=200**108; M=2*D**2
    rho=data['rho_specs'][0];assert tuple(int(rho[k]) for k in ('rnum','cm_num','cp_num'))==(193,50,300)
    G=data['T']['G'];P={i:list(t[0])for i,t in enumerate(data['T']['P'],-9)}
    def val(j,t):return P[j][t] if j in P else 0
    plain={j:val(j,0)for j in P}
    # First differences of the smoothed step with a single signed mark.
    nu=[]
    for n in range(4):
        k=n//2+1;a=2*(n%2)-1
        nu.append({j:val(-j,0)+a*(val(-j,k)-val(1-j,k))for j in range(-9,10)})
    assert all(sum(a.values())==D and min(a.values())>=0 for a in [plain,*nu])
    def conv(a,b):
        h=defaultdict(int)
        for i,x in a.items():
            for j,y in b.items():h[i+j]+=x*y
        return h
    # Compute one-step prices first. Apply the second kernel as a separate sum.
    curve={j:(193**abs(j)*200**(108-abs(j))) for j in range(-108,109)}
    def geom(j):return curve[j] if j<=0 else 2*H-curve[j]
    pre={};post={}
    for i,j in product(range(4),repeat=2):
        co=conv(plain,conv({-k:q for k,q in nu[i].items()},nu[j]))
        assert sum(co.values())==D**3
        for t in range(-81,82):post[t,i,j]=sum(m*geom(t+k)for k,m in co.items())
        for t in range(-72,73):pre[t,i,j]=sum(m*post[t+k,i,j]for k,m in plain.items())
    @cache
    def row(m,y,t):
        if y<=-12:q=G[m]
        elif y>=13:q=[(w,k+y,l) for w,k,l in G[388+t]]
        else:q=G[4+96*m+4*(y+11)+t]
        assert all(w>0 for w,_,_ in q)and sum(w for w,_,_ in q)==M
        assert len(q)==len({(k,l)for w,k,l in q})
        return q
    # Common denominator of one payment, including the signed correction.
    den=2*H*D**4*M
    def charge(m,x,s,y,t):
        after=D*sum(w*post[k-x,s,l]for w,k,l in row(m,y,t))
        before=M*pre[y-x,s,t]
        adjust=-50000 if y==6 else 300 if 7<=y<=12 else 0
        return after-before+adjust*curve[x]*(den//(10**12*H))
    def multiplier(x):
        return 1000 if x==0 else ((1036,1064,1073,1073) if x<0 else (1017,1026,1031,1034))[min(abs(x),4)-1]
    def height(x):return F(curve[x]*multiplier(x),H*1000)
    calc=[[]for i in range(4)];changed=checks=defects=0
    for m,y,t in product(range(4),range(-12,14),range(4)):
        old=data['alphas'][0][m][y+12][t];best=old
        for x in range(-50,51):
            fac=curve[x]*(den//(K*H));scale=multiplier(x)
            for s in range(4):
                h=charge(m,x,s,y,t);checks+=1
                assert h>=old*fac>=0
                # The staged floors are part of the certificate.
                b=1000*(h//fac)//scale
                assert b*scale*fac<=1000*h
                best=min(best,b)
                if h*1000<old*fac*scale:defects+=1
        changed+=old!=best
        calc[m].append(best)
    assert checks==168064 and changed==330 and calc==read_lean(lean)
    assert sha(json.dumps(sum(calc,[]),separators=(',',':')).encode())=='2febd44bbe62ff6b69fbfe67ff9255f96f1e5d38c06416adab941bc45a3128b2'
    # Four full rows at height 0. b=(-12,0) and a is moved from -13 to -12.
    assert row(0,-12,0)==row(0,-13,0)
    out=defaultdict(int)
    for m,y,t in row(0,-12,0):
        for v,l,j in row(0,y,t):out[l,j]+=m*v
    assert sum(out.values())==M**2
    def gain(y,t):
        return F(calc[0][4*(max(y,-12)+12)+t],K)if y<13 else F()
    # Insertion laws and all other factors are equal. The sole varying lower
    # product is the input height times the twice-inserted gain.
    assert gain(-13,0)==gain(-12,0)
    joint=sum(w*gain(l,j)for (l,j),w in out.items())/(M*M)
    product_change=(height(-12)-height(-13))*joint
    def moving_terms(x):
        return F(sum(w*(charge(0,x,0,l,j)+charge(0,l,j,x,0))for (l,j),w in out.items()),den*M*M)
    total_change=moving_terms(-12)-moving_terms(-13)
    assert F(14652,10**8)<product_change<F(14653,10**8)
    assert F(-11163,10**6)<total_change<F(-11162,10**6)
    assert defects==68230
    assert height(-12)>height(-13) and joint>0
    rev=lambda a:[a.numerator,a.denominator]
    return dict(checks=checks,profiles=416,reduced=changed,violations_if_old_gains_kept=defects,
        product_change=rev(product_change),payment_change=rev(total_change))
if __name__=='__main__':
    if len(sys.argv)not in [2,3]:raise SystemExit('Supply the six-bin ZIP and optionally the Lean table.')
    table=Path(sys.argv[2]) if len(sys.argv)==3 else ROOT/'tables/Q7TiltCode.lean'
    print(json.dumps(apply(Path(sys.argv[1]),table),sort_keys=True,indent=1))

