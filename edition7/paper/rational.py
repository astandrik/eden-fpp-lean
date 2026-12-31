"""Small exact checks for the v7 manuscript. Python 3.11+ with -IB -S.
This verifies the scalar arithmetic, not the two full certificates."""
from fractions import Fraction as Q
from functools import lru_cache
from math import factorial,floor
import sys,json
assert __debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode
m=Q(40169095996119,10**14)
u=Q(10**17,244709030338783178)
new_m=Q(40169171120966,10**14)
other_m=Q(40169170901641,10**14)
new_u=Q(10**17,244709069338783178)
ln2upper=Q('0.6931471808')
def require(statement,name):
    if not statement:raise ValueError(name)
def log1p(x,r):
    x=Q(x);assert x>=0 and r>0
    z=x/(2+x)
    return 2*sum(z**(2*i+1)/(2*i+1)for i in range(r))
def log1p_upper(x,r):
    x=Q(x);z=x/(2+x)
    return log1p(x,r)+2*z**(2*r+1)/((2*r+1)*(1-z*z))
def taylor(x,n):
    return sum(Q(x)**j/factorial(j)for j in range(n+1))
def rounded(q,digits=12,up=False):
    z=Q(q)*10**digits
    k=-floor(-z)if up else floor(z)
    assert (k>=z if up else k<=z)and abs(z-k)<1
    return ('-' if k<0 else '')+str(abs(k)//10**digits)+'.'+str(abs(k)%10**digits).zfill(digits)
def results():
    assert m<other_m<new_m<new_u<u
    assert 244717294466606890-8225127823712==244709069338783178
    assert 244709030338783178+(-13+2*26)*10**9==244709069338783178
    assert rounded(new_u,12)=='0.408648524021'and rounded(new_u,12,True)=='0.408648524022'
    assert new_m-m==Q(75124847,10**14)
    assert u-new_u>Q(651,10**10)
    old=Q(10**17,244506386786418781)-Q(401430268786,10**12)
    reduction=100*(1-(new_u-new_m)/old)
    assert Q('7.935')<reduction<Q('7.945')
    assert log1p_upper(1,12)<ln2upper
    assert 2*10**153+Q(10**139,2**58)*2**62<2**511
    assert 2048*(2**84-1)*2**62<2**157
    assert (2**120+2**157)<2**159
    return dict(lower=rounded(new_m,14),six_bin=rounded(other_m,14),
        upper_exact='100000000000000000/244709069338783178',upper_outward=rounded(new_u,16,True),
        gain_lower=rounded(new_m-m,14),gain_upper_floor=rounded(u-new_u,18),
        width_ceiling=rounded(new_u-new_m,18,True),narrower_percent_floor=rounded(reduction,7))
def lower():
    rho=Q(193,200);beta=Q(1,10**24);eps=Q(1200,2**95)
    assert max(1036*rho,1017*rho,1073*rho**2)<=1000
    assert rho**22/1000>Q(5,10**8)
    assert rho**24/(100*50000)>=Q(300,10**12)
    assert rho**27/5000>Q(1,20000) and Q(5,10**8)<rho**30/10**6
    assert Q(1,25000)+Q(1,100000)==Q(1,20000)
    assert 416*sum(12+9*t+19 for t in range(55))==6269120
    assert 4*26*4*101*4==168064
    assert 46000*4*10**156<2**580 and 1024+2*62==1148<1200
    assert 10+15*16+4==254 and 254+3==257
    assert 66+20*121==2486
    assert sum((66 if d==0 else 121)*(159+3*d)*159 for d in range(21))==74969136
    R=116700000000000000;T=5*R;n=2*T+2;a=7180126311
    X=4*R-a;Y=4*R
    assert (X,Y)==(466799992819873689,466800000000000000)
    B=1430614153;variance=Q(87688809832696100242846573,5*10**25)
    assert (B-11)**2>=2*T*variance
    v=Q(248941289575222360000000000,10**26)
    fee=Q(7778,10**8)
    cap=v+(n*eps+3*fee*Q(10001,10000)*(1+2*(n+1)*beta)/(1-Q(12,10000)))/4
    r=Q('2.489471315652933131')
    assert 0<r-cap<Q(1,10**18)
    s=Q(1,241355417);theta=s*new_m
    b=Q('11.95');c=Q('1.609457914')
    assert c>2*ln2upper+log1p_upper(Q(1,4),10)+Q(1,50000)
    assert taylor(b,36)>150000 and taylor(20,10)>20
    assert theta*X>=40 and 2*theta*X>b>0
    h=log1p(s,3)*(X-B)/r-theta*X-c
    k=log1p(s,3)*(Y-B)/r-theta*X-c-b
    assert h>Q('0.00001257') and k>Q('0.00001260')
    return dict(speed_slack_floor=rounded(r-cap,25),first_slack_floor=rounded(h,16),
       second_slack_floor=rounded(k,16),initial_slack_floor=rounded((B-11)**2-2*T*variance,7))
def cost(g):return (g-1)*Q(65,81)
def mean():
    n=10**6;M=Q('412691.96')
    s=Q(9372,10**6);g=134;J=3834;L=n//2;B=M/2
    assert 2*J+7==7675 and m*g*J-B>25
    a=Q(9328355288244,10**15);z=Q(894572357559,10**11)
    assert log1p(s,3)>a and a*m*g>Q(1,2)
    assert z>=13*ln2upper-log1p(Q(517,7675),3)
    gap=a*(B-cost(g))-s*L*u-z
    assert gap>Q('0.00000102')
    assert n*new_m==Q('401691.71120966') and n*m<Q('401691.71120966')
    return dict(mean_lower=rounded(n*new_m,8),mean_upper=rounded(M,2),excess_floor=rounded(gap,17))
rows=[
    (397430,415830,238,4203,1048,755,15270,32,18339,18,1,5),
    (391230,423020,95,10528,2664,2442,13552,199,15232,184,1,55),
    (397200,416200,240,4168,1107,843,10340,35,15273,22,616,9),
    (391000,423400,95,10528,2725,2529,14122,208,19756,198,773,61)]
def window(args):
    a,b,g,J,S,T,p,j,q,k,num,exp=args
    n=10**6;M=Q('412691.96')
    s=Q(S,10**5);t=Q(T,10**5)
    require(g*J>=n+g,'vertical reserve')
    require(0<t<Q(1,2) and s>0,'tilts')
    lp=log1p(s,3);lm=Q(floor((log1p(1-2*t,9)-ln2upper)*10**13),10**13)
    require(3*lp*m*g>=1,'geometric tail')
    h=log1p(Q(p,10000)-1,3)-j*ln2upper-(s*a-lp*(m*n-cost(g)/2))
    r=log1p(Q(q,10000)-1,3)-k*ln2upper-(-t*b-lm*M)
    require(h>0 and r>0,'directed exponents')
    fail=(2*J+7)*Q(p,10000*2**j)+Q(q,10000*2**k)
    require(fail<Q(num,10**exp),'joint failure')
    if a==391230:assert fail<Q(9765,10**59)
    return dict(bounds=[a,b],budget=f'{num}/10^{exp}',failure_ceiling=rounded(fail,exp+9,True),
      margins_floor=[rounded(h,14),rounded(r,14)])
def model():
    sites=[(x,y)for x in range(-1,4) for y in range(-1,2)]
    bonds=[(i,j)for i,(x,y)in enumerate(sites)for j,(a,b)in enumerate(sites[:i])if abs(x-a)+abs(y-b)==1]
    assert len(bonds)==22
    def solve(unique):
        @lru_cache(None)
        def f(mask):
            if mask>>sites.index((2,0))&1:return Q(0)
            neighbors=[]
            for i,j in bonds:
                inside=mask>>i&1
                if inside!=mask>>j&1:neighbors.append(j if inside else i)
            if unique:neighbors=sorted(set(neighbors))
            assert neighbors
            return (1+sum(f(mask|(1<<k))for k in neighbors))/len(neighbors)
        answer=f(1<<sites.index((0,0)))/2
        assert f.cache_info().currsize==2055
        return answer
    actual=solve(False);altered=solve(True)
    assert actual==Q(45836146215611861,62731791360000000)
    assert altered==Q(73,81)>actual
    return dict(U1=str(actual),states=2055,wrong_per_vertex=str(altered))
def check():
    data=dict(bounds=results(),lower=lower(),mean=mean(),windows=[window(r)for r in rows],rectangle=model())
    tests=[]
    for i,j,value in [(1,3,10527),(0,1,415829),(0,0,397431),(3,10,772)]:
        case=list(rows[i]);case[j]=value
        try:window(case)
        except ValueError as e:tests.append(str(e))
        else:raise AssertionError(('invalid change accepted',case))
    return dict(**data,rejected=tests)
if __name__=='__main__':print(json.dumps(check(),indent=2,sort_keys=True))

