"""Exact scalar implications of the stated Eden inequalities, Python 3.12.
This check assumes the analytic inequalities and finite row certificates.
The separate Lean kits establish them. No floating-point comparisons are used.
"""
from fractions import Fraction as F
from math import factorial
import json
if not __debug__:raise SystemExit("Run with assertions enabled.")
def taylor(x,k):
    assert isinstance(x,F) and x>=0
    return sum((x**j)/factorial(j) for j in range(k))
def exp_minus(x,k=12):
    """Upper bound for exp(-x)."""
    assert x>=0
    return taylor(F(x)/64,k)**(-64)
def log_bounds(x,k=25):
    assert x>=1
    q=F(x-1,x+1)
    lower=2*sum(q**(2*j+1)/(2*j+1) for j in range(k))
    return lower,lower+2*q**(2*k+1)/((2*k+1)*(1-q*q))
def log_reduced(x):
    n=0
    while x>=2:
        x/=2
        n+=1
    l,u=log_bounds(x)
    a,b=log_bounds(F(2))
    return l+n*a,u+n*b
def fixed(x,n=12):
    t=x*10**n
    assert t.denominator==1 and x>=0
    a,b=divmod(t.numerator,10**n)
    return str(a)+'.'+str(b).zfill(n)
def check():
    theta=F('0.527632742082371917')
    assert log_bounds(F(100,59),15)[0]>theta
    c=F('1.3728496')
    B,S=434953314,10**9
    assert theta/c>F('0.3843339737')
    assert F(S,B)>F('2.299097') and 1/F('0.3843339737')<F('2.601904')
    # The six-window allowance and the price rescaling.
    test=F('1.3728492')
    lam=F(4321247915177881,3147649367500000)
    assert lam==test-F(42,2*75543584820) < test
    lo=theta/lam;hi=F(4*B-1,4*S+43)
    assert hi==F(1739813255,4000000043)
    assert F('0.384334085775197')<lo<hi<F('0.434953309074252')
    assert 1/hi>F('2.29909734938') and 1/lo<F('2.60190297195')
    for advances,slack in enumerate([11,17,18,14,16,18,19,17,17,17,22,22,14],start=1):
        assert 4*slack>=43+advances
    N=10**6
    m=499997
    assert N==2*m+6
    assert 6566*2048+1183==13448351 and 8*13448351==107586808
    # Integer row check at the independently selected example.
    P,R=31441037,31250000
    eta=F('0.014')
    assert F(S*(P-R),P)//eta==434002860
    w,L,U=847043142,2099609362,1094400139
    assert 1000*(P*L-R*U)-P*(10**12+14*w)==7485683338444
    assert divmod(10371572,2048)==(5064,500)
    rate=F('0.006094574296');start=F('0.069667')
    assert taylor(rate,6)>F(P,R)
    assert taylor(start,6)>(1+F('1.39')*eta)/(1+F('0.43')*eta)/(1-eta)**4
    qn,qm,qc=map(F,('6094.6196','3047.31416','3047.3142'))
    assert (N-4)*rate+start<=qn and (m-4)*rate+start<=qm
    assert 1/(1+qc-qm)+2*exp_minus(F('20.77'),7)<1
    a,b,D=F('217479.12'),F('0.5144'),7
    assert F('1367870430')/S<F('1.5')
    assert F('5.501')+F((m-4)*B,S)<=a
    z=F('0.00543');H=572500;u=219150
    g=F('0.9998')
    assert z*(u-a)>9 and c*u-H*theta+z*a<F('-20.77')
    assert 1-exp_minus(9,7)-2*exp_minus(F('20.77'),7)>g
    l=F('0.005415310701269');x=F('7.378222977');r=F('1.122192918527')
    assert log_bounds(1+z,3)[0]>l
    assert taylor(x/64,7)>r and r**(-64)<=g*g/(1+H*z*b)
    assert z*(D+2*a)+x<=l*F('437507.57932')
    log_l,log_h=log_bounds(1+z,8)
    cost_l,cost_h=log_reduced((1+H*z*b)/g**2)
    assert F('437507.57931644992020') < (z*(D+2*a)+cost_l)/log_h
    assert (z*(D+2*a)+cost_h)/log_l < F('437507.57931644992021')
    assert F('437508.362247')-F('437507.57932')==F('0.782927')
    scale=10**12
    early=[F(k,scale)for k in (17615828,69522288)]
    for t,e in zip([384326,384327],early):assert exp_minus(N*theta-c*t,16)<=e
    line=[F(k,scale)for k in (4755754122,1206055696,1154)]
    for y,v in zip([435712,435810,436800],line):assert exp_minus(eta*y-qn)<=v
    data=[
        (439102,569112,218700,'0.007368','7.684325',4839773361),
        (439165,569177,218725,'0.007464','7.697475',3567489757),
        (440165,570163,219100,'0.008920','7.878803',20475369)]
    point=[]
    for x,H,u,s,w,k in data:
        s,w=F(s),F(w)
        assert 0<s<1
        t=s/(1-s)
        mix=2*eta/(2*eta+s+t)
        assert mix*(s+t)==2*(1-mix)*eta
        assert (eta+c)*u-H*theta-qc<=F('-20.77')
        assert exp_minus(w)<=1/(1+H*t*b)
        first=exp_minus(mix*s*x-mix*(t*D+w)-2*(1-mix)*qc)
        second=exp_minus(eta*u-qc)
        assert first+2*second<=F(k,scale)
        if x==439165:
            r=F(35667687758295,10**16);h=F(3604905840,10**16)
            assert first<=r and second<=h
            assert F(k,scale)-(r+2*h)==F(25,10**16)
        point.append(F(k,scale))
    a1=1-early[0]-line[0];a2=1-early[0]-point[0]
    a3=(1-line[1])*(1-point[1])-early[0]
    a4=(1-line[2])*(1-point[2])-early[1]
    assert [int(v*scale) for v in [a1,a2,a3,a4]]==[995226630050,995142610811,995213141310,999910001189]
    assert fixed(a3,24)=='0.995213141310341851505872'
    assert fixed(a4,24)=='0.999910001189023628575826'
    return dict(point_upper='437507.57932',early=list(map(fixed,early)),
                line=list(map(fixed,line)),point=list(map(fixed,point)),
                separate=[fixed(a1),fixed(a2)],joint=fixed(a3,24),earlier_joint=fixed(a4,24))
if __name__=='__main__':print(json.dumps(check(),indent=2,sort_keys=True))
