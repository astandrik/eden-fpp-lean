"""Small exact checks for the sixth edition. Only Python's standard library is needed.

The tests take the local comparison and the two reduction lemmas as inputs.
They do not establish the comparison for every configuration. The complete
Lean development is separate. No input files or network are used.
"""
from fractions import Fraction as Q
from functools import lru_cache
from math import comb, factorial
from itertools import product
if not __debug__:
    raise SystemExit("Python assertions must be enabled.")

def enclosure(z, n):
    """Bounds on log(1+z) for z nonnegative by summing a geometric majorant."""
    assert z >= 0 and n >= 1
    x = Q(z,2+z)
    a = 2*sum(x**(2*i+1)/(2*i+1) for i in range(n))
    return a,a+2*x**(2*n+1)/((2*n+1)*(1-x*x))

def fmt(x):
    assert x >= 0
    v = (10**18*x)//1
    return f'{v//10**18}.{v%10**18:018d}'

def logarithm_control():
    # The moment estimate uses 0<t<1. The one-sided Taylor bound in
    # Table 2 uses only its subrange 0<t<1/2. This is a negative test.
    t = Q(7,8)
    w = (1-2*t)/(3-2*t)
    assert w == Q(-3,5)
    bad = 2*sum(w**(2*i+1)/(2*i+1) for i in range(9))-Q(6931471808,10**10)
    # log(1-t) = -3 log 2. Even an upper bound lies below 'bad'.
    assert bad > -3*enclosure(1,10)[0]+Q(9,10**6)

def lower():
    radius,offset = 3149658153,1179755
    T = 5*radius
    width = 2*T+1
    X,Y = 4*radius-offset,4*radius
    assert (width,X,Y)==(31496581531,12597452857,12598632612)
    assert 0 <= offset < 4*radius and X <= Y <= 2*T
    K,A = 2**60,2**61
    lam,beta,eta = Q(1,4096),Q(4,10**12),Q(8,10**6)
    eps = Q(1024,A)+Q(58,K)+6*lam*beta
    assert eps==Q(894213798957,140737488355328000000000000)
    v = Q(249075553320840493662526434,10**26)
    speed = v+(2*eta+(width-1)*eps+3*lam)/4
    assert speed == Q(4279492819507716305275647733993650481,1717986918400000000000000000000000000)
    # Each lazy increment is a centered pair of Bernoulli variables.
    p = Q(comb(2048,1024),4**1024)
    assert (3*1024+1)*p*p <= Q(955008,10**6)
    m = 172*width
    B = 187887
    assert Q(86*63)+Q(172*171,8)<53*172
    assert width-1<=2**35 and m>=1024 and 36*53==1908
    assert 7*(B-11)>1908
    assert (7*(B-11)-1908)**2-Q(318336,10**6)*m==Q(4946632,15625)
    s,c,b = Q(1,39632),Q(1609457914,10**9),Q(1195,100)
    l,u = enclosure(s,3)
    a = Q(401430268786,10**12)
    angle = a*s*X
    assert angle>40 and c>=enclosure(4,40)[1]+Q(1,50000)
    assert sum(b**i/factorial(i) for i in range(40))>150000
    dx,dy = l*(X-B)/speed-angle-c,l*(Y-B)/speed-angle-c-b
    assert dx>Q(14,10**8) and dy>Q(24,10**8)
    # Even the upper logarithm cannot reach the next tick in this fixed test.
    # This is a limitation of this set of parameters only.
    assert u*(X-B)/speed < (a+Q(1,10**12))*s*X+c
    assert a>Q(401401002706,10**12) and a>Q(40143,10**5)
    print("Lower time, exact",a)
    print("Scalar test margins, rounded down",fmt(dx),fmt(dy))
    return a

def upper():
    shifts=[172426769627101696,14566401771116220,12833972215186746,
            2134901079862010,-1096030131874743,511383786539763,
            -196226382730877,-38709572451745]
    extra=[40310485545,90844087241,126617427192,-50000000000]
    def moment(seq):return sum(k*z for k,z in enumerate(seq,1))
    assert (moment(shifts),moment(extra))==(244505984935477178,401850941603)
    speed = Q(moment(shifts)+moment(extra),10**17)
    end = 1/speed
    assert end==Q(10**17,244506386786418781)
    assert Q(408987271515,10**12)<end<Q(408987271516,10**12)
    sizes=[(66 if d==0 else 121,159+3*d,13+828*(78+d)) for d in range(21)]
    assert sum(q for q,_,_ in sizes)==2486
    assert sum(q*n*159 for q,n,_ in sizes)==74969136
    assert sum(q*l*(13+828*78)for q,_,l in sizes)==11732599498334
    assert 10**139%2**61==0 and 2*10**153+2*10**139<2**511
    assert 2**120+80*2**(92+53)<2**159
    print("Upper time, exact",end)
    return end

def rectangle():
    """L=1. One recurrence uses edge multiplicity, the other deliberately drops it."""
    vertices=list(product(range(-1,4),range(-1,2)))
    links=[(i,j)for i,a in enumerate(vertices)for j,b in enumerate(vertices)
           if i<j and abs(a[0]-b[0])+abs(a[1]-b[1])==1]
    start,target=vertices.index((0,0)),vertices.index((2,0))
    assert len(vertices)==15 and len(links)==22
    @lru_cache(None)
    def both(S):
        if S>>target & 1:return Q(0),Q(0)
        ends=[j if S>>i&1 else i for i,j in links if (S>>i^S>>j)&1]
        assert ends
        return tuple((1+sum(both(S|1<<i)[k]for i in group))/len(group)
                     for k,group in enumerate([ends,set(ends)]))
    exact,collapsed=(x/2 for x in both(1<<start))
    assert both.cache_info().currsize==2055
    assert exact==Q(45836146215611861,62731791360000000)
    assert collapsed==Q(73,81) and collapsed!=exact
    print("Exact rectangle U_1",exact)
    print("Control dropping edge multiplicity",collapsed)

def main():
    logarithm_control()
    a,b=lower(),upper()
    old=(Q(400234241705,10**12),Q(10**28,24395186016480318590202839368))
    assert old[0]<a<b<old[1]
    ratio=100*(1-(b-a)/(old[1]-old[0]))
    assert round(ratio,2)==Q(2195,100)
    print("Width and percent reduction, rounded down",fmt(b-a),fmt(ratio))
    rectangle()

if __name__=="__main__":
    main()
