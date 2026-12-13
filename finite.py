"""Rational end-to-end arithmetic after the recorded finite scans.
Run with no arguments, or supply two fresh outputs in lower, upper order.
"""
import sys
from pathlib import Path
from math import ceil, floor
sys.path.insert(0,str(Path(__file__).resolve().parent))
from controls import RUN, checked

if len(sys.argv)==1:
    low,high=RUN/"lower-scalar.log",RUN/"new-scalar.log"
elif len(sys.argv)==3:
    low,high=map(Path,sys.argv[1:])
else:
    raise SystemExit("Pass either zero or two log paths")
rate, tilt, last = checked(low.read_text(),high.read_text())

# Push probability, the first moment and the positive exponential moment
# forward to the first complete horizontal row of the startup rectangle.
from collections import Counter,defaultdict
from itertools import product
from fractions import Fraction as F
import math
zero=lambda:(F(0),F(0),F(0))
def newmoment(vals,s,a,b,c):
 p,u,z=vals[s]
 vals[s]=p+a,u+b,z+c
eta=F(14,1000)
xcoords=range(5)
ycoords=range(-1,2)
cells=set(product(xcoords,ycoords))
rows={y:set(product(xcoords,[y])) for y in ycoords}
nbr={v:[u for u in cells if abs(v[0]-u[0])+abs(v[1]-u[1])==1] for v in cells}
start={frozenset({(0,0)}):(F(1),F(0),F(1))}
done=defaultdict(zero)
nvisited=0
while start:
 nvisited+=len(start)
 nxt=defaultdict(zero)
 for seen,(p,u,z) in start.items():
  ends=[y for y,r in rows.items() if r<=seen]
  if ends:
   assert len(ends)==1 and (4,ends[0]) in seen
   newmoment(done,ends[0],p,u,z)
   continue
  opt=Counter(w for x in seen for w in nbr[x] if w not in seen)
  d=sum(opt.values())
  assert d>eta
  for x,count in opt.items():
   newmoment(nxt,seen|{x},p*count/d,(u+p/d)*count/d,z*count/(d-eta))
 start=nxt
P,M0,M=map(sum,zip(*done.values()))
assert P==1 and done[-1]==done[1]
def out(x,nd=23):
 r=x*10**nd
 return F(math.floor(r),10**nd),F(math.ceil(r),10**nd)
def dec(x,n=23):
 t=abs(x)*10**n;d=math.floor(t)
 return ('-' if x<0 else '')+str(d//10**n)+'.'+str(d%10**n).zfill(n)
assert nvisited==2863
print("Startup: 2863 masks. Mean and moment truncated to 23 decimals",dec(M0),dec(M))

# For 0 <= q < N+2, upper bound the remainder by a geometric sum.
def poly(q,N):
 assert q>=0 and q<N+2
 u=S=F(1)
 for i in range(1,N+1):u=u*q/i; S+=u
 return (S,S+u*q/(N+1)/(1-q/(N+2)))
def loglowhigh(y):
 x=y-1
 assert 0<=x<F(1,10)
 lo=sum((-1)**(i-1)*x**i/i for i in range(1,23))
 return lo,lo+x**23/23
def loss(q):
 a,b=poly(q,130)
 return (1/b,1/a)
def boundlog(y,a):
 t=F(a)
 assert y<poly(t,75)[0]
 return t
def up12(q):return math.ceil(q*10**12)

# The lower endpoint follows from a separate enclosure of the logarithm.
u=F(41,159)
theta0=2*sum(u**(2*i+1)/(2*i+1) for i in range(32))
theta1=theta0+2*u**65/(65*(1-u*u))
theta=F(".527632742082371917")
assert theta<theta0 and floor(theta0/rate*10**10)==floor(theta1/rate*10**10)==3843339737
mu0=F(3843339737,10**10)
mu1=F(last["B"],10**9)
assert rate*mu0<theta and mu1==F(".434953314")
assert floor(10**6/mu1)==2299097 and ceil(10**6/mu0)==2601904
print("Rate, lower, upper",rate,mu0,mu1)
print("Strict log margin exceeds",dec(theta-rate*mu0,18))

m=499998
n=10**6
f,C0,C1=[F(tilt[key],10**9) for key in ("B","seed","min")]
def upper(j):
    return (loglowhigh(out(M)[1])[1]+loglowhigh((1+eta*C0)/(1+eta*C1))[1]
            +(j-4)*loglowhigh(1+eta*f)[1])

Q = F("3047.325493850366")
Qn = F("6094.658059602953")
assert upper(m)<Q and upper(n)<Qn
s=F(".00737")
t=s/(1-s)
b=F(".535262")
D=F("4.773376")
H,t0=569100,218700
beta=2*eta/(2*eta+s+t)
h=s*beta
assert 0<h<s<1 and (1-s)*(1+t)==1 and (1-beta)*eta==beta*(s+t)/2
assert h==F(512097817,106198307750) and beta==F(277936400,424793231)
ell=boundlog(1/(1-h),"0.00483375396847501549")
k=b*ell/h
Wlog=boundlog(1+H*t*k,"7.726729116601408")
def evaluate(c0):
    budget=2*loss(eta*t0-Q)[1]+4*loss(theta*H-c0*t0)[1]
    def early(x):
        return up12(loss(theta*n-c0*x)[1])
    def line(x):
        return up12(loss(eta*x-Qn)[1])
    def point(x):
        r=h*x-ell*D-beta*Wlog-2*(1-beta)*Q
        return up12(loss(r)[1]+budget)
    return ([early(x) for x in (384326,384327)] +
            [line(x) for x in (435712,435810,436705,436800)] +
            [point(x) for x in (439102,439165,440098,440165)])

a,old_a,l1,l2,l3,l4,p1,p2,p3,p4 = vals = evaluate(rate)
assert vals==[17615828,69522288,4942221280,1253343628,4533,1199,
              4959512103,3660463391,41727583,30492937]
print("Ten tail bounds in trillionths",vals)
S=10**12
joint=(S-l2)*(S-p2)-S*a
assert joint==995073164971466637122548 and joint//S==995073164971
assert S-a-l1==995040162892 and S-a-p1==995022872069 and S-a-l2-p2==995068577153
print("Line [384326,435712]",S-a-l1)
print("Point [384326,439102]",S-a-p1)
print("Joint [384326,435810] and [384326,439165]",joint//S)
print("Joint before rounding",joint,"/ 10^24. Union alone",S-a-l2-p2,"/ 10^12")
assert S-old_a-l4-p4==999899983576 and ((S-l4)*(S-p4))//S-old_a==999899983576
base=evaluate(F("1.37285"))
assert S-base[1]-base[5]-base[9]==999888430577
print("Old joint thresholds, width 13 with original and refined rates",
      S-base[1]-base[5]-base[9], S-old_a-l4-p4)
print("Old marginal thresholds, width 13 with refined rate",S-old_a-l3,S-a-p3)

# The ninth mean sweep is distinct from the p=14 tilted comparison.
cap=F("217477.02")
H2,tt=571900,218910
z=F(".00544")
gap=F(last['V_seed']-last['V_min_OG'],10**9)
assert gap==F(".5748869")
assert M0 < F("2.394746") and F("2.394746")+(m-4)*mu1+gap < cap
residual=loss(z*(tt-cap))[1]+2*loss(theta*H2-rate*tt-z*cap)[1]
assert residual<F(".00043")
den=F("0.005425256645064593")
assert den<loglowhigh(1+z)[0]
kernel=boundlog(1+H2*z*b,"7.418344601410366")
penalty=boundlog(1/F(".99957"),"0.000430092476511")
mean=(z*(D+2*cap)+kernel+2*penalty)/den
assert ceil(mean*10**6)==437508362247 and mu0*n==F("384333.9737")
print("Mean ceiling using outward constants",dec(mean,16))
print("Mean interval [384333.9737,437508.362247]")
print("PASS: draft 5, including comparison at the previous thresholds")
