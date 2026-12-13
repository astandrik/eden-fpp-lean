"""An independent check of the displayed arithmetic. No imports from the
certificate calculation. Decimal is used solely for diagnostic printing.
The 5x3 startup and 5x2 connection are enumerated by columns. Logs use
-log(1-v) with a geometric remainder. Negative exponentials use alternating
degree 30 and 31 polynomials on [0,1], followed by powering to 64.
"""
from decimal import Decimal, getcontext
from fractions import Fraction as F
from functools import lru_cache
from math import ceil
from pathlib import Path

if not __debug__:
    raise RuntimeError("Enable assertions")
getcontext().prec = 52


def dec(x):
    return str(Decimal(x.numerator) / Decimal(x.denominator))[:28]


def edges(rows):
    horizontal = [(rows*i+j, rows*(i+1)+j) for i in range(4) for j in range(rows)]
    vertical = [(rows*i+j, rows*i+j+1) for i in range(5) for j in range(rows-1)]
    return horizontal + vertical


def arrivals(graph, mask):
    for v, w in graph:
        if ((mask >> v) ^ (mask >> w)) & 1:
            yield mask | (1 << v) | (1 << w)


e3 = edges(3)
finish = [sum(1 << (3*i+j) for i in range(5)) for j in range(3)]
eta = F(14,1000)


@lru_cache(None)
def start(mask):
    if any(mask & row == row for row in finish):
        return F(1), F(0)
    nxt = [start(new) for new in arrivals(e3,mask)]
    assert len(nxt) >= 2
    return (sum(v for v,m in nxt)/(len(nxt)-eta),
            (1+sum(m for v,m in nxt))/len(nxt))


M, mu0 = start(2)
assert start.cache_info().currsize == 2863
assert mu0 == F(9764917125583704661189294236881,4077643383099715244175360000000)
print("Startup masks",start.cache_info().currsize,"moment",dec(M),"mean",dec(mu0))

e2 = edges(2)
front = sum(1 << (2*i) for i in range(5))
states = sorted((i for i in range(1024) if i & front),key=int.bit_count,reverse=True)
P = dict.fromkeys(states,0)
inn = {i:list(arrivals(e2,i)) for i in P}
adv = {i:[((i & front) << 1) | (1 << j) for j in range(0,10,2) if i & (1 << j)] for i in P}
assert len(P)==992 and sum(len(inn[i])+len(adv[i]) for i in P)==9072
for sweep in range(24):
    W = {}
    for i in states:
        numerator = 10**6 + sum(W[j] for j in inn[i]) + sum(P[j] for j in adv[i])
        degree = len(inn[i]) + len(adv[i])
        W[i] = -((-numerator)//degree)
        assert degree*(W[i]-1) < numerator <= degree*W[i]
    if sweep < 23:
        P = W
b = F(max(W[i]-P[i] for i in P),10**6)
D = 4+F(max(P.values())-min(P.values()),10**6)
assert (b,D)==(F("0.535262"), F("4.773376"))
print("Strip states",len(P),"slope",b,"intercept",D)


def record(prefix):
    lines = (Path(__file__).parent/"runs/new-scalar.log").read_text().splitlines()
    line = next(l for l in lines if l.startswith(prefix))
    return {x.split("=")[0]:int(x.split("=")[1]) for x in line.split()
            if "=" in x and x.split("=")[1].isdigit()}


src = record("CERT p=14 ")
non = record("sweep=9 ")
cost0 = F(non["V_seed"]-non["V_min_OG"],10**9)
start_cost = F(src["seed"],10**9)
end_cost = F(src["min"],10**9)
cost = F(src["B"],10**9)
assert src["B"] == ceil(F(src["num"]*10**12,src["den"]))
assert (cost0,start_cost,end_cost,cost)==tuple(map(F,[
    "0.574886900","0.941147788","0.359267302","0.436660776"]))
assert non["B"]==434953314
assert F("2.394746")+F(non["B"],10**9)*499994+cost0 < F("217477.02")

# Rational lower/upper enclosures on a fixed grid.
scale = 10**30


def floor_grid(x):
    return F(x*scale//1,scale)


def ceil_grid(x):
    return F(ceil(x*scale),scale)


def one_log(x):
    assert 1 <= x <= 2
    v = 1-1/x
    total, power = F(0), F(1)
    for i in range(1,121):
        power *= v
        total += power/i
    return floor_grid(total),ceil_grid(total+power*v/(121*(1-v)))


def log_pair(x):
    count = 0
    while x>2:
        x /= 2
        count += 1
    lo,hi = one_log(x)
    a,c = one_log(F(2))
    return lo+count*a,hi+count*c


def neg(u,side):
    assert 0<u<64
    v = (ceil_grid(u) if side==0 else floor_grid(u))/64
    term = total = F(1)
    for i in range(1,32):
        term *= -v/i
        total += term
        if i==30:
            high = total
    assert 0 < total <= high <= 1
    if side==0:
        return floor_grid(floor_grid(total)**64)
    return ceil_grid(ceil_grid(high)**64)


n,m,H,t0,c = 10**6,499998,569100,218700,F("1.3728496")
s = F("0.00737")
t = s/(1-s)
beta = 2*eta/(2*eta+s+t)
h = s*beta
assert 0<beta<1 and 0<h<s<F(1,2) and (1-s)*(1+t)==1 and beta*(s+t)/2==(1-beta)*eta
theta = log_pair(F(100,59))


def Q(j,side):
    pref = (1+eta*start_cost)/(1+eta*end_cost)
    return log_pair(M)[side]+log_pair(pref)[side]+(j-4)*log_pair(1+eta*cost)[side]


def tails(side,printed=None):
    # For upper bounds on failures use the lower enclosure for theta.
    ell = log_pair(1/(1-h))[side]
    k = b*ell/h
    qm,qn,th = printed if printed else (Q(m,side),Q(n,side),theta[1-side])
    main = D*ell+beta*log_pair(1+H*t*k)[side]+2*(1-beta)*qm
    pen = 2*neg(eta*t0-qm,side)+4*neg(th*H-c*t0,side)
    early = [neg(n*th-c*x,side) for x in (384326,384327)]
    line = [neg(eta*x-qn,side) for x in (435712,435810,436705,436800)]
    point = [neg(h*x-main,side)+pen for x in (439102,439165,440098,440165)]
    return early+line+point


def units(x):
    return ceil(x*10**12)


printed = F("3047.325493850366"),F("6094.658059602953"),F("0.527632742082371917")
assert Q(m,1)<=printed[0] and Q(n,1)<=printed[1] and printed[2]<=theta[0]
lo,hi = tails(0),tails(1)
assert all(0<=a-b0<F(1,10**18) for a,b0 in zip(hi,lo))
assert list(map(units,hi))==list(map(units,tails(1,printed)))==[
    17615828,69522288,4942221280,1253343628,4533,1199,4959512103,3660463391,41727583,30492937]
print("Ten outward tail bounds in trillionths",list(map(units,hi)))
u,v,w = (F(units(hi[i]),10**12) for i in (0,3,7))
fkg = (1-v)*(1-w)-u
assert fkg==F("0.995073164971466637122548")
assert (10**12*fkg)//1==995073164971
assert fkg-(1-u-v-w)==v*w

# With only L <= T and the three tail bounds, disjoint failures are possible.
# This four-atom law is not a product-edge percolation model.
atoms = [(F("384325.5"),400000,u), (435811,435811,v), (400000,439166,w),
         (400000,400000,1-u-v-w)]


def mass(predicate):
    return sum((p for L,T,p in atoms if predicate(L,T)),F(0))


assert all(L<=T and p>0 for L,T,p in atoms) and sum(p for L,T,p in atoms)==1
assert mass(lambda L,T:L<=384326)==u
assert mass(lambda L,T:L>=435810)==v
assert mass(lambda L,T:T>=439165)==w
assert mass(lambda L,T:L>=435810 and T>=439165)==0<v*w
assert mass(lambda L,T:384326<=L<=435810 and 384326<=T<=439165)==1-u-v-w<fkg

H2,z,a = 571900,F("0.00544"),F("217477.02")
loss = neg(z*(218910-a),1)+2*neg(theta[0]*H2-c*218910-z*a,1)
assert loss<F("0.00043")
avg = (z*(D+2*a)+log_pair(1+H2*z*b)[1]+2*log_pair(1/F("0.99957"))[1])/log_pair(1+z)[0]
assert ceil(avg*10**6)==437508362247
print("Mean ceiling before rounding",dec(avg))
print("PASS: printed enclosures, Harris value",dec(fkg),"and the dependence control")
