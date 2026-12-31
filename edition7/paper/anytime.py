"""Integer windows on a single event for all n, using the two input rates.
Small rational witnesses for the two square roots and the exponent are
checked by the companion Lean file. No rectangle enumeration is needed."""
import argparse,sys,json,math
from fractions import Fraction as Q
from pathlib import Path
assert __debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode
sys.path.insert(0,str(Path(__file__).resolve().parent))
from rational import new_m as m,new_u as u,ln2upper as C,log1p
def raise_sqrt(x,d):
    assert x>=0 and d>0
    a=math.isqrt((x*d*d).__floor__())
    out=Q(a+1,d)
    assert (out-1/Q(d))**2<=x<out*out
    return out
def ceiling_log(n):
    k=(n-1).bit_length()
    assert 1<=n<=2**k
    return k,C*k-log1p(Q(2**k,n)-1,3)
def cert(n):
    assert isinstance(n,int) and n>0
    k,v=ceiling_log(8*n)
    j,y=ceiling_log(2*10**5*n*(n+1))
    scale=10**12*max(1,math.isqrt(n)//10000)
    r=raise_sqrt(2*(v+y)/(m*n),scale)
    p=raise_sqrt(n*u,scale)
    t=raise_sqrt(v,scale)
    M=(p+t)**2+n%2
    high=math.ceil(M+y+raise_sqrt(2*M*y,scale))
    def test(a):
        if not a:return True,0
        z=n*m/a
        j=(z.numerator//z.denominator).bit_length()-1
        assert j>=0 and 1<=z/2**j<2
        # Range reduction makes short-distance lower bounds more informative.
        return j*log1p(1,3)+log1p(z/2**j-1,3)>=r+r*r/2,j
    def ok(a):return test(a)[0]
    a=0;b=math.floor(n*m)+1
    while b-a>1:
        pos=(a+b)//2
        if ok(pos):a=pos
        else:b=pos
    assert ok(a)and (b>m*n or not ok(b))
    assert high>=M+y and (high-M-y)**2>=2*M*y
    row=dict(n=n,lower=a,upper=high,k=k,j=j,r=str(r),p=str(p),t=str(t))
    if test(a)[1]:row['powers']=test(a)[1]
    return row
def lean(rows):
    print("""import LogSplit7
open V7Anytime
set_option autoImplicit false
set_option maxHeartbeats 10000000
set_option maxRecDepth 40000
set_option exponentiation.threshold 20000000
namespace SampleCalculations""")
    for i,w in enumerate(rows):
        proof="checked" if 'powers'not in w else f"splitCheck (i:={w['powers']})"
        print(f"""theorem window{i} : Bounds {w['n']} {w['lower']} {w['upper']} := by
  apply {proof} (k:={w['k']}) (j:={w['j']}) (p:={w['p']})
    (t:={w['t']}) (r:={w['r']})
  norm_num [Better, Check, under, over, EdenFitted.Rate.odd3, lowerRate, upperRate, δ, EdenDistance.bend, Finset.sum_range_succ]
#print axioms window{i}""")
    print('end SampleCalculations')
if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('distances',nargs='*',type=int)
    parser.add_argument('--lean',action='store_true',help='Write a Lean proof of each pair of rounded thresholds to standard output.')
    opts=parser.parse_args()
    if any(n<=0 for n in opts.distances):parser.error('Use positive integer distances.')
    rows=[cert(n)for n in (opts.distances or [10**i for i in range(3,9)])]
    if opts.lean:lean(rows)
    else:print(json.dumps(rows,indent=1))

