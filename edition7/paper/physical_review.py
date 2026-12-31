"""Independent arithmetic cross-check, all operations exact. Does not import project code or call Lean."""
from pathlib import Path
from functools import cache
from fractions import Fraction as Q
from math import gcd
from hashlib import sha256
from itertools import product
import ast,json,re,sys
assert __debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode and sys.flags.no_site
home=Path(__file__).resolve().parent
if len(sys.argv)!=3:
    raise SystemExit('Use python3.12 -IB -S physical_review.py KIT CONTACTS')
kit,work=map(lambda z:Path(z).resolve(),sys.argv[1:])
src=work/'src';ctrl=kit/'controls';data=kit/'dual'
def digest(f):return sha256(f.read_bytes()).hexdigest()
assert digest(kit/'inputs.json')=='82f3f90c10cb0c8650b9bbe745965de1a2ec6139740b15eec5821fe52a25bb16'
plan=json.loads((kit/'inputs.json').read_bytes());assert plan['root']=='FiveOptima7'
assert len(plan['order'])==len(plan['modules'])==102
assert digest(kit/'SHA256SUMS')=='89f5cd244049a2b261bb29f2b1d9db8e909705073ea02e804e31e26c7ac8733e'
for rec in (kit/'SHA256SUMS').read_text().splitlines():
    h,n=rec.split('  ',1)
    assert re.fullmatch(r'[a-zA-Z0-9_./+-]+',n) and '..' not in n and not n.startswith('/')
    assert (kit/n).resolve()==kit/n and digest(kit/n)==h
for n,record in plan['modules'].items():
    f=src/(n+'.lean')
    assert f.resolve()==f and digest(f)==record['sha']
code=[src/(n+'.lean')for n in plan['order']]
inputs=[*code,*(ctrl/(k+'Physical7.lean')for k in ('Reference','Statement','Apply')),ctrl/'InvalidPhysical7.txt',*sorted(data.glob('*.json'))]
assert len(inputs)==len(set(inputs))==114 and all(f.resolve()==f for f in inputs)
buf={f:f.read_bytes()for f in inputs}
L={f.stem:buf[f].decode() for f in inputs if f.suffix=='.lean'}
J={f.stem:json.loads(buf[f])for f in inputs if f.suffix=='.json'}
assert len(J)==8 and all((home/'constraints'/f.name).read_bytes()==buf[f]for f in inputs if f.suffix=='.json')
tex=(home/'eden-fpp-v7.tex').read_text()
T={}
for n,sec in [('18b','18.2'),('18c','18.3'),('18ca','18.3.1'),('18cb','18.3.2')]:
    marker=r'\hdr{'+sec+'}'
    assert tex.count(marker)==1
    T[n]=tex.split(marker,1)[1].split(r'\newpage',1)[0]
    assert T[n].strip()
def one(expr,text):
    ans,=re.findall(expr,text,re.M)
    return ans
def num(v):return int(v,16)if v.startswith('0x') else int(v)
def vec(t):return [num(s) for s in re.findall(r'0x[0-9a-f]+|-?\d+',t)]
def named(f,n):return vec(one(r'^def '+n+r' : [^=\n]+?=\s*⟨([^⟩]+)⟩',L[f]))
def digestRows(r):return sha256(json.dumps(r,separators=(',',':')).encode()).hexdigest()
def dot(a,b):return sum(x*y for x,y in zip(a,b,strict=True))
def val(row,x):return row[0]+dot(row[1:],x)
def plus(a,b):return [x+y for x,y in zip(a,b,strict=True)]
def mul(k,a):return [x*k for x in a]
def basis(i):return [int(j==i)for j in range(13)]
def shift(t):return [t]+[0]*12
def walk(node,seen):
    if node not in seen:
        seen.add(node)
        for n in re.findall(r'^import (\w+)$',L[node],re.M):
            if n in L:walk(n,seen)

vals=L['W7Data']
def integer(n):return int(one(r'^def '+n+r' : (?:Int|Nat) := (\d+)$',vals))
def digits(n):return ast.literal_eval(one(r'^def '+n+r' : List (?:Int|Nat) := (.+)$',vals))
A,B,D=(integer(q)for q in ['D','b','stepUnit'])
assert (A,B,D)==(10**12,10**17,10**16)
M=6*B*A*A*D
assert M==6*10**57 and B**3*A**2*D**4==10**139
weights=list(range(1,9))+list(range(1,5))
assert named('Seven7','price')==[0]+weights==[0]+J['input75']['weights']
base=[int(x) for x,k in sorted(re.findall(r'\((-?\d+)\) \+ x.x(\d+)',L['PortAffine7']),key=lambda z:int(z[1]))]
seed=dot(base,weights)
rev=named('CurrentRadius7','revised')
assert seed==244709030338783178 and plus(base,rev)==digits('shifts')+digits('pp')
increments=[list(map(int,line))for line in re.findall(r'^([1-4])&\\\((-?\d+)\\\)&\\\((-?\d+)\\\)&([5-8])&\\\((-?\d+)\\\)\\\\$',T['18b'],re.M)]
assert len(increments)==4
for i,c,z,j,t in increments:assert (c,t,z)==(rev[i-1],rev[j-1],rev[i+7])
N=seed+dot(weights,rev)
assert N==244709083731903178 and N*4086485-10**24==34166358349330
ex=ast.literal_eval(one(r'^def extra : .+? := (.+)$',L['X7Codes']))
assert sorted(set(ex))==ex and len(ex)==47
aux=ast.literal_eval(one(r'^def auxSpecs : [^=]+= (\[[^\]]+\])',L['W7Gauge']))
assert [v[3]for v in aux]==digits('aux') and len(aux)==33
assert one(r'^def gauge .+? := (\d+)$',L['W7Gauge'])=='0'
masks=digits('masks')
K,X,Z=[{} for _ in range(3)]
def decode(s):
    tag,word=s.strip().split()
    assert tag in ('Int.negSucc','Int.ofNat')
    return num(word)if tag=='Int.ofNat'else ~num(word)
for matrix,token,name in [(K,'K','sites'),(X,'X','skew'),(Z,'Z','raw')]:
    support=digits(name)
    literal={n:r for n,r in re.findall(r'^private def (entry'+token+r'\d+_\d+) : List Int := \[(.+)\]$',vals,re.M)}
    assert len(literal)==11*len(support)
    for u in range(11):
        names=one(r'^\s*\| '+str(u)+r' => \[(entry'+token+r'\d+_[^]]+)\]$',vals).split(', ')
        for i,q in zip(support,names,strict=True):
            row=[decode(x)for x in literal[q].split(',')]
            matrix[u,i]=[(j,c)for j,c in zip(support,row,strict=True)if c]
def lin(m,u,f,i):return sum(c*f(j)for j,c in m.get((u,i),()))
def site(u,f):
    @cache
    def g(i):
        if i< -9:return 0
        if i>=21:return B*f(i)if i%3==0 else 0
        return lin(K,u,f,i)
    return g
seq={(int(c),int(j)):ast.literal_eval(v)for c,j,v in re.findall(r'^\s*\| (\d), (\d) => (\[.*\])$',vals,re.M)}
assert len(seq)==9 and all(len(t)==15 for t in seq.values())
stencil=[[(-i+j-3*e,v)for j in range(3)for e,v in enumerate(seq[i,j],-7)if v]for i in range(3)]
def kernel(f):return cache(lambda i:sum(t*f(i+p)for p,t in stencil[i%3]))
def eta(a,k):return 1 if a<k else -k if a==k else 0
theta=digits('theta')
def vertex(a,j):return 0 if a==3 else A*eta(a,j)-theta[j]
def atom(p,a):
    @cache
    def g(i):
        t,i=divmod(i,3)
        if not i:return A if t>=p else 0
        return vertex(a,i)if t==p else 0
    return g
def ext(t):
    if t>=828:
        h,p=ex[t-828]
        return h,p,3
    return (t//3)%11,t//33-10,t%3
@cache
def mass(t):
    mask,p,a=ext(t);g=site(mask,kernel(atom(p,a)))
    result=[]
    for i in range(-9,69,3):
        dif=g(i)-g(i-3)
        for tag in range(3):
            total=2*A*dif+sum((3 if j==1 else 1)*eta(tag,j)*(A*g(i+j)+theta[j]*dif)for j in (1,2))
            result.append(total)
    assert len(result)==78 and sum(result)==M and min(result)>=0,(t,sum(result))
    return result
def occupied(u,j):return j==0 or 0<j<5 and not (masks[u]>>(j-1))&1
def rise(u,t):
    h=max(0,t)
    m=sum(2**(j-1)for j in range(1,5)if h-j!=t and not occupied(u,j-h))
    return {0:8,4:9,6:10}.get(m,m%8)
def allowed(d,u,v,s,t,q,r):
    # A nonempty closed subset exists iff some singleton can be closed without violating an exit.
    if not (0<=u<11 and 0<=v<11 and 0<=d<21 and (d or u<=v) and 0<=t<875 and 0<=r<875 and 0<=s<78+d and 0<=q<78):return False
    w,p,c=ext(t);z,pp,cc=ext(r)
    gate={1:p-(5 if c!=3 else 0),3:pp-(5 if cc!=3 else 0)}
    offsets=[(0,1,s-43),(2,3,q-43),(0,2,d)]
    offsets+=[(j,i,-a)for i,j,a in offsets]
    us=[u,w,v,z]
    for seedrow,k0 in product(range(4),range(3)):
        todo=[(seedrow,k0)];seen=set()
        while todo:
            a,k=todo.pop()
            if (a,k)in seen:continue
            seen.add((a,k))
            if k<0 or k>=3 or not occupied(us[a],k) or a in gate and -k<=gate[a]+3:break
            todo.extend((a,n)for n in (k-1,k+1)if occupied(us[a],n))
            if any(i==a and k+b>=4 for i,j,b in offsets):break
            todo.extend((j,k+b)for i,j,b in offsets if i==a and occupied(us[j],k+b))
        else:return False
    return True
def signals(n,s,t):
    x=mass(t);b=3*s-75
    retained=[(atom(max(0,i+b)//3-21,max(0,i+b)%3),k)for i,k in enumerate(x)if i+b<n and k]
    total=cache(lambda j:sum(k*a(j)for a,k in retained))
    return total,kernel(total)
def auxAt(f,i):
    t,j=divmod(i,3)
    return sum(k*((f(3*(t+a)+d)if j==c else 0)-(f(3*(t-a)+c)if j==d else 0))for a,c,d,k in aux)
def side(u,v,d,left,right):
    # Take the twelve first differences analytically, without reading the derived rows.
    w,a=left;_,c=right
    g0=site(v,c)
    g=lambda i:g0(i-3*d)
    p=kernel(g)
    cen=site(u,p);con=kernel(cen);xsite=site(u,a)
    @cache
    def loc(t):
        h=max(0,3*t)
        return site(rise(u,t),lambda i:p(i+h))
    def length(t,i):
        if t<=-5 or occupied(u,-t):return 0
        return cen(i)-loc(t)(i-3*max(0,t))
    out=[0]*13
    ix=range(-42,-42+3*(max(17,d+6)+15))
    for i in ix:
        axial=sum(length(1-j,i)+length(-1-j,i)for j in range(5)if occupied(u,j))
        cross=sum(length(d-j,i)for j in range(5)if occupied(v,j))
        out[0]+=a(i)*B*D*(2*axial+4*cross+4*lin(X,u,p,i))+B*D**3*w(i)*lin(Z,u,g,i)
        out[0]-=D**2*(w(i)*auxAt(cen,i)+g(i)*auxAt(xsite,i))
    for j in range(1,9):
        t=j*3
        raw=site(u,lambda i:p(i+t)-p(i-t))
        out[j]=-D*sum(a(i)*(cen(i+t)-cen(i-t)-raw(i))for i in ix)
    for j in range(1,5):
        t=j*3
        raw=site(u,kernel(lambda i:p(i+t)-p(i-t) if i%3==0 else 0))
        out[8+j]=-sum(a(i)*((con(i+t)-con(i-t)if i%3==0 else 0)-raw(i))for i in ix)
    out[0]+=dot(out[1:],base)
    return out
def calculate(addr):
    d,u,v,s,t,q,r=addr
    left,right=signals(159+3*d,s,t),signals(159,q,r)
    res=plus(side(u,v,d,left,right),side(v,u,-d,right,left))
    div=gcd(*res);assert div>0
    return [a//div for a in res],div
def check_rows():
    rows=J['input75']['rows'];assert len(rows)==75
    assert len(set(tuple(z['addr'])for z in rows))==75
    derived=[];scales=[]
    for ix,z in enumerate(rows):
        assert allowed(*z['addr']),('inadmissible',ix,z['addr'])
        a,s=calculate(z['addr'])
        original=[z['a']]+z['r']
        assert a==original,('bad',ix,z['addr'],[j for j,(u,v)in enumerate(zip(a,original,strict=True))if u!=v])
        derived.append(a);scales.append(s)
    print('raw rows',len(rows),len(set(map(tuple,derived))),'unique, sha',digestRows(derived))
    return derived,scales
if __name__=='__main__':table,scales=check_rows()
def digitsTex(line):return [int(a)for a in re.findall(r'\d+',line.replace(r'\,',''))]
def rowsTex(n):
    return [digitsTex(s)for s in T[n].splitlines()if re.fullmatch(r'\d+(?:&\d+){4,6}\\\\',s)]
def coordinates(z):
    d,u,v,s,t,q,r=z
    return [d,u,v,13+875*s+t,13+875*q+r]
def crosscheck_mapping():
    z=J['input75']['rows'];k=J['assignment']['core'];rest=J['assignment']['supplement']
    assert sorted(k+rest)==list(range(75))and len(k)==17
    texrows=rowsTex('18c');t2=rowsTex('18ca')
    assert k[:7]==[24,43,0,28,56,22,5] and [a[0]for a in t2]==list(range(7,17)) and [a[-1]for a in t2]==k[7:]
    assert ','.join(map(str,k[:7]))in T['18ca']
    allrows=texrows+[r[1:-1]for r in t2]
    assert len(allrows)==17
    assert [coordinates(z[i]['addr'])for i in k]==allrows
    dup=[(j,i)for i in range(75)for j in range(i)if table[i]==table[j]]
    assert dup==[(58,62),(59,63)]
    assert vec(one(r'^def pool := core \+\+ \[(.+)\]$',L['FiveOptima7']))==rest
    assert vec(one(r'^def core := seven \+\+ \[([^\]]+)\]$',L['FiveOptima7']))==list(range(7,17))
    assert vec(one(r'^def seven : List Row := \[(.+)\]$',L['Seven7']))==list(range(7))
    for i in rest:assert named('FiveOptima7','line'+str(i))==table[i]
    omitted=[]
    for i,h in enumerate(k):
        d,u,v,a,b=allrows[i]
        ids=z[h]['addr']
        local_src='Seven7'if i<7 else 'MoreRows7'if i<15 else 'BorderRows7'
        assert named(local_src,'contact'+str(i))==table[h]
        cell=L['PortCell'+str(i)]
        code=' '.join(map(str,allrows[i]))
        assert code in cell
        scal=int(one(r' = (\d+) \* evaluate contact'+str(i)+r' x :=',cell))
        assert scal*(1 if i==16 else (6*A*A)**2)==scales[h],i
        geometry=L['SevenGeometry7'if i<7 else 'MoreRows7'if i<15 else 'BorderRows7']
        assert f'theorem pass{i} : allowed {code} := by'in geometry
        if i<7:
            q=J['seven']['rows'][i]
            assert q['addr']==ids and q['scale']==scales[h] and table[h]==[q['a']]+q['r']
        for depth,s,t,c in [(d,ids[3],ids[4],a),(0,ids[5],ids[6],b)]:
            assert 13<=c<13+875*(78+depth)
            bad=[j for j in range(78)if not 0<=3*s+j-75<159+3*depth]
            if bad:omitted.append((i,c,len(bad),sum(mass(t)[j]!=0 for j in bad)))
            if c==64650:continue
            assert all(not mass(t)[j]for j in bad)
            f,g=signals(159+3*depth,s,t)
            m,p,c0=ext(t);a0=site(m,kernel(atom(p,c0)))
            raw0=cache(lambda j:a0(j-3*(s-43)))
            corr=kernel(raw0)
            assert all(f(j)==6*A*A*raw0(j) and g(j)==6*A*A*corr(j)for j in range(-137,203))
    print('omitted (id,code,count,nonzero)',omitted)
    assert omitted==[(4,66498,27,0),(15,49008,9,0),(16,64650,63,57)]
    clip=L['ClipSignals7']
    pairs=ast.literal_eval(one(r'^def coefficients : List [^\n]+ :=\s+(\[[^\]]+\])',clip))
    assert pairs==list(enumerate(mass(762)[:15],144))
    assert pairs==[(int(i),int(m))for m,i in re.findall(r'^\s+(\d+) \* a (\d+) i',clip,re.M)]
    assert mass(762)[15]>0 and 0<sum(r[1]for r in pairs)<M
    print('first positive excluded mass',mass(762)[15])
    wrong=J['contrast']['x']
    assert named('StrictFamily7','previous')==wrong
    assert [i for i,c in enumerate(table) if val(c,wrong)<0]==[3,71,72,73,74]==J['contrast']['negative75']
    assert dot(weights,wrong)==81601359391 and val(table[k[16]],wrong)<0
    assert not any(val(c,rev)<0 for c in table)
    targets=[('Seven7','common',53359999572,10**12),('Seven7','hit',53384759182,1008067821833),
        ('GainData7','hit',53393120000,1010792161688),('FiveOptima7','high',80167004812,None),
        ('FiveOptima7','budgeted',53463793713,1035000000000)]
    assert len(set(tuple(named(f,n))for f,n,_,_ in targets))==5
    for f,n,g,b in targets:
        point=named(f,n);radius=max(map(abs,point))
        scores=[val(c,point)for c in table]
        assert min(scores)>=0 and dot(weights,point)==g and (b is None or radius<=b)
        if n=='hit':assert radius==b
        if n in ('high','budgeted'):
            p=J['points']['free'if n=='high'else 'box']
            assert p['x']==point and p['G']==g and p['N']==seed+g
        print(f,n,'g',g,'radius',radius,'strict positive',sum(m>0 for m in scores))
    for f,ns,names in [('FullGain7','Box7.Full',['both','cost_ratio']),('PhysicalRadii7','Port7',['necessary_radii']),
                  ('StrictFamily7','Port7.Tight',['row16','limit','difference']),('FiveOptima7','Port7.Finite',['between','same_five'])]:
        assert ('namespace '+ns+'\n') in L[f]
        for decl in names:
            assert L[f].count('\ntheorem '+decl+' ')==1,(decl,f)
            assert ns+'.'+decl.replace('_',r'\_') in ''.join(T[n]for n in ['18c','18ca','18cb']),(ns,decl)
    closure=set();walk('FiveOptima7',closure)
    assert len(closure)==len(list(src.glob('*.lean')))==102
    for x in closure:assert not re.search(r'\b(sorry|sorryAx|axiom|native_decide|unsafe|admit)\b',L[x]),x
    assert 'ArticleRim7'not in closure and 'import ArticleRim7'in L['ApplyPhysical7']
    bad=buf[ctrl/'InvalidPhysical7.txt'].decode().splitlines();reference=L['ReferencePhysical7'].splitlines()
    assert bad[:4]==reference[:4]
    rebuilt=[]
    for s in bad[4:]:
        q,term=s.removeprefix('example : ').rsplit(' := ',1)
        rebuilt+=['#check @'+term,'#check ('+q+')']
    assert rebuilt==reference[4:] and len(bad)==32 and len(set(rebuilt[1::2]))==28
    print('local module closure',len(closure),'wrong pairs',len(bad)-4)
    return [table[h]for h in k]
if __name__=='__main__':core=crosscheck_mapping()
def transpose(rows):return list(zip(*rows,strict=True))
def mix(coefs,rs):return [dot(coefs,u)for u in transpose(rs)]
def eqs(a,b):
    # Bareiss elimination. A final exact substitution is required.
    n=len(a);ar=[list(r)+[v]for r,v in zip(a,b,strict=True)]
    assert all(len(row)==n+1 for row in ar)
    prev=1
    for i in range(n):
        p=next(j for j in range(i,n)if ar[j][i])
        ar[p],ar[i]=ar[i],ar[p]
        z=ar[i][i]
        for j in range(i+1,n):
            for k in range(i+1,n+1):
                v,r=divmod(ar[j][k]*z-ar[j][i]*ar[i][k],prev)
                assert r==0
                ar[j][k]=v
        prev=z
    x=[Q(0)]*n
    for i in reversed(range(n)):
        x[i]=(ar[i][-1]-dot(ar[i][i+1:-1],x[i+1:]))/Q(ar[i][i])
    assert all(dot(r,x)==v for r,v in zip(a,b,strict=True))
    return x
def above(q,n):return plus(q,shift(-n))
def below(q,n):return plus(mul(-1,q),shift(n))
def outer(cap):return core[:7]+[above(basis(3),-cap)]+[below(basis(i),cap)for i in range(9,13)]
def prove(cube,assumptions,target,cert):
    z,*f=cert
    assert min(cert)>=0 and len(f)==len(assumptions)
    residual=plus(mul(z,plus(shift(1),target)),mul(-1,mix(f,assumptions)))
    assert residual[0]>cube*sum(map(abs,residual[1:]))
def bound_radius():
    v=named('Seven7','dividing')
    assert len(v)==13 and min(v)>0
    for j in (0,1,10**12):
        c=mix(v[1:],outer(j));assert c[1:]==mul(-v[0],weights)
        if j==10**12:assert c[0]//v[0]==53359999572
    for goal,expect in [(53384759182,1008067821830),(53393120000,1010792161684)]:
        # Derive the optimum over the reals directly from a positive supporting combination.
        gap=v[0]*goal-mix(v[1:],outer(0))[0];slope=sum(v[8:])
        R=Q(gap,slope)
        assert -((-R)//1)==expect
        a=[r[1:]for r in outer(0)]
        scale=R.denominator
        rhs=[-scale*r[0]for r in outer(R)]
        assert all(int(y)==y for y in rhs)
        z=[u/scale for u in eqs(a,list(map(int,rhs)))]
        assert max(map(abs,z))==R and dot(weights,z)==goal
        print('real optimum over seven for target',goal,'floor, residual scaled 10^8',R//1,int((R%1)*10**8))
    prove(10**12,outer(10**12),below([0]+weights,53359999572),v)
def bounded():
    for cap,k,n in [(1033631834952,'chosenDual',53461001019),(1035000000000,'searchDual',53463793713)]:
        cert=named('DualFree7',k)
        assert len(cert)==14 and [i for i,c in enumerate(cert[1:]) if not c]==[7] and min(cert)>=0
        rows=outer(cap)+[core[11]];z=cert[0]
        c=mix(cert[1:],rows)
        assert c[1:]==mul(-z,weights)and c[0]//z==n
        prove(cap,rows,below([0]+weights,n),cert)
        obj=J['dual'][str(cap)]
        assert cert==[obj['den']]+obj['multipliers'] and obj['offset']==c[0]and obj['max_gain']==n
        pt=eqs([r[1:]for i,r in enumerate(rows)if i!=7],[-r[0]for i,r in enumerate(rows)if i!=7])
        assert pt==list(map(Q,obj['continuous']))and dot(pt,weights)==Q(c[0],z)
        assert max(map(abs,pt))<=cap
        if cap==1035000000000:
            assert min(val(r,pt)for r in table)>=0
        print('fixed radius',cap,'real LP floor',n,'zero dual indices',[7])
def unbounded():
    for f,name,mult,goal,obj in [('StrictFamily7','active','weights',80167004812,J['second']['certificate']),
                                ('DualFree7','freeRows','coeff',81601359391,J['dual']['free'])]:
        t=L[f]
        y=vec(one(r'^def '+mult+r' : List ℕ := \[([^\]]+)\]',t))
        d,p=(num(one(r'^def '+n+r' : ℤ := (\w+)$',t))for n in ['den','intercept'])
        ids=vec(one(r'^def '+name+r' := \[(.+)\]',t));physical=[core[i]for i in ids]
        assert ','.join(map(str,ids))in T['18cb']
        assert d==obj['den'] and p==obj['offset'] and goal==obj['max_gain'] and y==obj['multipliers']
        assert d>0 and min(y)>0 and len(y)==len(ids)==len(set(ids))==12
        combo=mix(y,physical)
        assert combo==[p]+mul(-d,weights)and p//d==goal
        x=eqs([r[1:]for r in physical],[-r[0]for r in physical])
        assert x==list(map(Q,obj['continuous']))and dot(weights,x)==Q(p,d)
        if f=='StrictFamily7':
            assert ids==J['second']['ids'] and [J['assignment']['core'][i]for i in ids]==J['second']['rows']
            assert min(val(r,x)for r in table)==0 and J['second']['N']==seed+goal
        else:
            sx=named('StrictFamily7','previous')
            assert min(val(r,sx)for r in physical)>0 and val(core[16],sx)<0
            assert dot(weights,sx)==goal
            neighbors=[xx for xx in product(*[{v//1,-((-v)//1)}for v in x])if dot(xx,weights)==goal]
            assert len(neighbors)==199 and all(min(val(r,y)for r in physical)<0 for y in neighbors)
        print(f,'dual denominator decimal digits',len(str(d)),'gain floor',p//d)
def parsed_group(n,k):
    s=L[n].split('def '+k+' : List ')[1].split(':= [',1)[1]
    s=re.split(r'(?m)^(?:theorem |def )',s)[0]
    return [vec(match)for match in re.findall(r'⟨([^⟩]+)⟩',s)]
def tree(n,m,threshold,cap,nodes):
    center=named(n,'center');assert max(map(abs,center))<=cap
    assert (f'def large : List Row := outer {cap} ++ [geRow price {threshold}]')in L[n]
    large=outer(cap)+[above([0]+weights,threshold)]
    src=[[val(r,center)]+r[1:]for r in large]
    targets=[plus(shift(96),mul(s,basis(i)))for i in range(1,13)for s in [1,-1]]
    for t,c in zip(targets,parsed_group(n,'narrow'),strict=True):prove(2*cap,src,t,c)
    simple=parsed_group(n,'reduced')
    assert len(simple)==14
    for t,c in zip(simple,parsed_group(n,'roundOut'),strict=True):prove(96,src,t,c)
    expr=L[m].split('def proofTree : Tree :=',1)[1].split('theorem branch_receipt')[0]
    pat=re.compile(r'\(\.step\s+(⟨[^⟩]+⟩)\s+\((-?\d+)\)\s+\((-?\d+)\)\s+(⟨[^⟩]+⟩)\s+(⟨[^⟩]+⟩)\s+\[')
    pos=0;leaves=0;layers=0;nr=0
    def read(rows,depth):
        nonlocal pos,leaves,layers,nr
        assert depth<=15
        layers=max(layers,depth)
        while expr[pos].isspace():pos+=1
        g=pat.match(expr,pos)
        assert g,(m,pos,expr[pos:pos+35])
        pos=g.end();nr+=1
        form,lo,hi,lb,hb=g.groups()
        t=vec(form);a,b=int(lo),int(hi)
        prove(96,rows,above(t,a),vec(lb))
        prove(96,rows,below(t,b),vec(hb))
        if a>b:leaves+=1
        for v in range(a,b+1):
            if v>a:
                assert expr[pos]==','
                pos+=1
            read(rows+[below(t,v),above(t,v)],depth+1)
        while expr[pos].isspace():pos+=1
        assert expr[pos:pos+2]=='])',expr[pos:pos+17]
        pos+=2
    read(simple,1)
    assert not expr[pos:].strip()and nr==nodes
    print(m,'bounds verified',24+14+2*nr,'nodes',nr,'leaves',leaves,'depth',layers)
def arithmetic():
    bound_radius();bounded();unbounded()
    tree('Seven7','Partition7',53384759182,1008067821832,188)
    tree('GainData7','GainCuts7',53393120000,1010792161687,326)
    assert 10**24//4086485+1-seed==53384759182
    assert Q(1033631834952,1008067821833)<Q('1.02536')
    assert Q(1033631834952,1010792161688)<Q('1.02260')
    assert 0<Q(B,N)-Q('0.40864845527536')
    assert Q(B,244709110505787990)>Q('0.40864845527536')
    assert Q(B,N)-Q(B,244709110505787990)<Q(44711,10**12)
    assert Q(B,N)-Q(B,244709083802576891)<Q(119,10**12)
    caps=[('53359999572','244709083698782750'),('53463793713','244709083802576891'),('80167004812','244709110505787990')]
    plain=T['18cb'].replace(r'\,','')
    for gain,num0 in caps:assert int(num0)==seed+int(gain) and f'\\({gain}\\)&\\({num0}\\)'in plain
    assert '44711 / 10^12'in L['StrictFamily7'] and '119 / 10^12'in L['StrictFamily7']
    assert '0.40864845527536'in T['18cb'] and '4.4711\\cdot10^{-8}'in plain and '1.19\\cdot10^{-10}'in plain
    print('article prices',float(Q(B,N)),float(Q(B,244709110505787990)),float(Q(B,244709083802576891)))
if __name__=='__main__':arithmetic()
def check_geometry():
    """All exterior codes by multiplicity of signatures computed directly from the four row condition."""
    from collections import Counter
    bits=[tuple(k for k in range(3) if n>>k&1)for n in range(8)]
    def own(m,i):
        a=bits[i]
        return all(occupied(m,k)and all(j in a or not occupied(m,j)for j in [k-1,k+1])for k in a)
    def link(h,m,i,j):
        return all(k+h<4 and (k+h in bits[j]or not occupied(m,k+h))for k in bits[i])
    @cache
    def signature(u,v,h,x):
        found=set()
        for a,b in product(range(8),repeat=2):
            if own(u,a) and own(v,b) and link(h,v,a,b) and link(-h,u,b,a) and all(-k>x+3 for k in bits[b]):
                if b and not a:return None
                found.add(a)
        assert 0 in found
        return tuple(sorted(found))
    def pair(u,v,gap,X,Y):
        if X is None or Y is None:return False
        return all(not(i or j)or not(link(gap,v,i,j) and link(-gap,u,j,i))for i,j in product(X,Y))
    signatures=Counter(signature(u,v,h,x)for u,v,h,x in product(range(11),range(11),range(-4,5),range(-6,-2)))
    assert sum(signatures.values())==4356
    hist=Counter()
    for t in range(875):
        u,p,a=ext(t)
        hist[u,min(-3,max(-6,p-(0 if a==3 else 5)))]+=1
    assert len(hist)==44
    @cache
    def counts(d,u):
        H=Counter()
        for s in range(78+d):
            for (v,x),q in hist.items():H[signature(u,v,max(-4,min(4,s-43)),x)]+=q
        assert sum(H.values())==(78+d)*875
        return H
    centers=[(d,u,v)for d,u,v in product(range(21),range(11),range(11))if d or u<=v]
    assert len(centers)==2486 and sum(159*(159+3*d)for d,_,_ in centers)==74969136
    total=sum(c1*c2 for d,u,v in centers for X,c1 in counts(d,u).items()for Y,c2 in counts(0,v).items() if pair(u,v,d,X,Y))
    print('signature multiplicities',dict(signatures),'allowed pairs',total)
    assert len(signatures)==8 and signatures[None]==991 and total==4341662341564
    for row in J['input75']['rows']:
        d,u,v,l,a,r,b=row['addr']
        def sig(k,h,t):
            s,p,m=ext(t)
            return signature(k,s,max(-4,min(4,h-43)),max(-6,min(-3,p-5*(m!=3))))
        assert pair(u,v,d,sig(u,l,a),sig(v,r,b))and allowed(d,u,v,l,a,r,b)
    for n in (2486,74969136,4356,total):
        assert str(n)in T['18b'].replace(r'\,','')
if __name__=='__main__':check_geometry()
def challenges():
    # Perturb each of 13 entries in each supporting constraint, keep the multipliers fixed.
    active=vec(one(r'^def active := \[(.+)\]$',L['StrictFamily7']))
    y=vec(one(r'^def weights : List ℕ := \[([^\]]+)\]',L['StrictFamily7']))
    S=[core[k]for k in active];comb=mix(y,S)
    imp=0
    for i,j in product(range(12),range(13)):
        w=[r[:]for r in S];w[i][j]+=1
        assert mix(y,w)!=comb
        imp+=1
    # Swap individual row labels vs simultaneous swaps of rows and dual coefficients.
    permutations=0
    for i in range(12):
        for j in range(i):
            w=S[:];z=y[:]
            w[i],w[j]=w[j],w[i];z[i],z[j]=z[j],z[i]
            assert mix(y,w)!=comb and mix(z,w)==comb
            permutations+=1
    subsets=0
    for i in [1,3,4]:
        a=J['input75']['rows'][J['assignment']['core'][i]]['addr']
        for loc in (4,6):
            k=a[loc]
            if k<828:continue
            shape,th=ex[k-828]
            for case in range(3):
                addr=a[:];addr[loc]=33*(th+10)+3*shape+case
                assert not allowed(*addr)
                subsets+=1
    assert subsets==12
    z=J['input75']['rows'][3]['addr']
    d,u,v,s,t,q,r=z
    assert z==[0,8,8,39,460,73,762]
    nominal=mul(scales[3],table[3])
    left,right=signals(159,s,t),signals(159,q,r)
    u1=side(u,v,d,left,right);u2=side(v,u,-d,right,left)
    assert plus(u1,u2)==nominal
    top=mass(r)[15];total=sum(mass(r)[:15])
    assert 0<top and total<M
    # Inserting the first omitted mass into the last included slot. Scaling back to M.
    def shift_edge(i):
        return right[0](i)+top*atom(158//3-21,158%3)(i)
    fake=(shift_edge,kernel(shift_edge))
    shifted=plus(side(u,v,d,left,fake),side(v,u,-d,fake,left))
    assert shifted!=nominal and mul(M,nominal)!=mul(total,nominal)
    print('perturbations',imp,'row swaps refused with fixed weights and accepted with matching dual',permutations,'geometry rejections',subsets)
    print('top-edge fold differences',sum(x!=t for x,t in zip(shifted,nominal,strict=True)))
    print('oriented nonzero counts',sum(x!=0 for x in u1),sum(x!=0 for x in u2))
    # A corrupted interval in each partition must be caught.
    for file,base,g,R,n in [('Partition7','Seven7',53384759182,1008067821832,188),
                            ('GainCuts7','GainData7',53393120000,1010792161687,326)]:
        s=L[file]
        L[file]=re.sub(r'(\.step ⟨[^⟩]+⟩ \(-?\d+\) )\((-?\d+)\)',lambda m:m[1]+'('+str(int(m[2])+1)+')',s,1)
        try:tree(base,file,g,R,n)
        except AssertionError:pass
        else:raise ValueError('Uncaught altered root')
        finally:L[file]=s
    print('rejected two wrong root intervals')

def extra_review():
    new=home/'extension'
    q=json.loads((new/'input76.json').read_bytes())
    assert q['weights']==weights and q['rows'][:75]==J['input75']['rows']
    assert q['sets']==[J['assignment']['core']+[75],list(range(76))]
    body=tex.split(r'\hdr{18.3.3}',1)[1].split(r'\newpage',1)[0]
    simple=body.replace(r'\,','')
    examples=json.loads((new/'attained.json').read_bytes())
    proof=json.loads((new/'cert.json').read_bytes())
    bound=(new/'source/ExtraBound7.lean').read_text()
    text=(new/'source/ContactSplit7.lean').read_text()
    geom=(new/'source/ExtraGates7.lean').read_text()
    fresh=table[:]
    for n,ix in enumerate((75,14,20),17):
        v=q['rows'][ix]
        assert allowed(*v['addr'])
        row,scale=calculate(v['addr'])
        assert row==[v['a']]+v['r']
        if ix==75:
            fresh.append(row)
            assert row==vec(one(r'^def contact17 : Box7.Row := ⟨([^⟩]+)⟩',geom))
        else:assert fresh[ix]==row
        coords=coordinates(v['addr'])
        assert ','.join(map(str,coords))in body
        spec=(new/'source'/f'ExtraCell{n}.lean').read_text()
        address=' '.join(map(str,coords))
        assert ('primitive (priceAt '+address+'))')in spec
        assert ('theorem pass'+str(n)+' : allowed '+address+' := by') in geom
        expected='contact17' if ix==75 else 'Port7.Finite.line'+str(ix)
        k=int(one(r'\(mul (\d+) ',spec))
        assert '(mul '+str(k)+' '+expected+') = true := by' in spec and scale==(6*A*A)**2*k
    assert len(fresh)==76 and val(fresh[-1],J['points']['free']['x'])<0 and val(fresh[-1],rev)>=0
    for idx,(tag,stem,winner,gain0)in enumerate([('short','Small','smallWinner',71854272726),('long','Large','largeWinner',71808042925)]):
        obj=proof[tag];series=obj['active']
        assert ','.join(map(str,series))in body and str(gain0)in simple
        section=bound.split('namespace '+stem+'\n')[1].split('end '+stem)[0]
        declared=one(r'^def picked := \[([^\]]+)\]$',section).split(', ')
        refs={f'contact{i}':k for i,k in enumerate(q['sets'][0])}
        refs.update({'Port7.Finite.line14':14,'Port7.Finite.line20':20})
        assert [refs[k]for k in declared]==series
        prices=vec(one(r'^def dual : List ℕ := \[([^\]]+)\]',section))
        den=num(one(r'^def sizeD : ℤ := (\w+)$',section))
        offset=num(one(r'^def total : ℤ := (\w+)$',section))
        assert min(prices)>0 and den>0 and mix(prices,[fresh[j]for j in series])==[offset]+mul(-den,weights)
        x=vec(one(r'^def '+winner+r' : Change := ⟨([^⟩]+)⟩',text))
        assert x==examples[tag] and dot(weights,x)==gain0==offset//den
        assert all(val(fresh[j],x)>=0 for j in q['sets'][idx])
        assert [j for j,r in enumerate(fresh)if val(r,x)<0]==([14]if idx==0 else [])
    H=max(map(abs,fresh[14][1:]))
    den=num(one(r'^def D : ℤ := (\w+)$',text))
    gap=num(one(r'^def gap : ℤ := (\w+)$',text))
    coeff=vec(one(r'^def weights : List ℕ := \[([^\]]+)\]',text))
    P=mix(coeff,[fresh[i]for i in proof['short']['active']])
    assert min(coeff)>0 and den>0 and gap>0
    r=plus(P,mul(den,fresh[14]))
    assert r[1:]==mul(-66*den*H,weights)
    assert r[0]+den*H*(2809461700-66*71854272726)==-gap
    rel=Q(B,seed+71808042925)
    assert Q(40864846923429,10**14)<rel and Q(B,N)-rel<Q(30752,10**12)
    assert '46229801'in simple and '244709102146826103'in simple
    assert '0.40864846923429'in simple and r'3.0752\cdot10^{-8}'in simple
    print('Verified the extra contact, 18/76 optima, 46229801 gap and mandatory violation of row 14.')
if __name__=='__main__':
    challenges()
    extra_review()
    print('PASS: physical reconstruction of 75 rows, two trees and five optima, plus the extra contact. No Lean program executed.')
