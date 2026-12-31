"""Integer enclosures for the axis and the whole right front at real times.
Input times are nonnegative exact fractions or decimals. The search is for
two witnesses. Its validity never requires monotonicity of the thresholds."""
from fractions import Fraction as Q
from pathlib import Path
import sys,json,argparse
assert __debug__ and sys.flags.isolated and sys.flags.no_site and sys.flags.dont_write_bytecode
sys.path.insert(0,str(Path(__file__).resolve().parent))
from anytime import cert,m,ceiling_log,log1p
def strict_after(w,t):
    # Integer positions do not require integer time witnesses.
    r=Q(w['r'])
    for margin in (Q(1,100),Q(1,10**12)):
        a=t+margin
        z=m*w['n']/a
        if z<1:continue
        h=(z.numerator//z.denominator).bit_length()-1
        assert 1<=z/2**h<2
        if h*log1p(1,3)+log1p(z/2**h-1,3)>=r+r*r/2:
            row=dict(w,lower=str(a))
            row.pop('powers',None)
            if h:row['powers']=h
            return row
    return None
def reached(w,t):
    if w['upper']<=t:return w
    n=w['n']
    M=(Q(w['p'])+Q(w['t']))**2+n%2
    _,y=ceiling_log(2*10**5*n*(n+1))
    # Squaring without this sign check would also admit small times.
    if t>=M+y and (t-M-y)**2>=2*M*y:
        return dict(w,upper=str(t))
    return None
def locate(t):
    if t<0:raise ValueError('negative observation time')
    if t==0:return dict(time='0',minimum=0,maximum=0,reached=None,excluded=None)
    cache={}
    def get(i):
        if i not in cache:cache[i]=cert(i)
        return cache[i]
    left=0
    right=1
    # On the left, even distances avoid the parity correction. Zero is attained.
    while reached(get(2*right),t):
        left,right=right,2*right
    while right-left>1:
        x=(left+right)//2
        if reached(get(2*x),t):left=x
        else:right=x
    m=2*left
    if reached(get(m+1),t):m+=1
    # To rule out n and everything beyond it, the lower bound must be strict.
    left=0
    right=1
    while not strict_after(get(right),t):
        left,right=right,2*right
    while right-left>1:
        x=(left+right)//2
        if not strict_after(get(x),t):left=x
        else:right=x
    n=right
    yes=reached(get(m),t) if m else None
    no=strict_after(get(n),t)
    assert 0<=m<n and (not m or yes and Q(yes['upper'])<=t) and no and t<Q(no['lower'])
    return dict(time=str(t),minimum=m,maximum=n-1,reached=yes,excluded=no)
def emit(rows):
    print("""import InverseRows7
import LogSplit7

/-! Witnesses for the spatial table. The comparison on the right is strict. -/
open V7Anytime V7Front
set_option autoImplicit false
set_option maxHeartbeats 16000000
set_option maxRecDepth 40000
set_option exponentiation.threshold 20000000
namespace FrontCalculations""")
    for i,row in enumerate(rows):
        if row['time']=='0':
            print(f"theorem position{i} : Certified 0 0 0 := V7Front.zero")
            print(f"#print axioms position{i}")
            continue
        for side in ['reached','excluded']:
            w=row[side]
            if w is None:continue
            checker="checked" if 'powers' not in w else f"splitCheck (i:={w['powers']})"
            print(f"""theorem {side}{i} : Bounds {w['n']} ({w['lower']}) ({w['upper']}) := by
  apply {checker} (k:={w['k']}) (j:={w['j']}) (p:={w['p']})
    (t:={w['t']}) (r:={w['r']})
  norm_num [Better, Check, under, over, EdenFitted.Rate.odd3, lowerRate, upperRate, δ,
    EdenDistance.bend, Finset.sum_range_succ]
#print axioms {side}{i}""")
        rule=f'two_lines reached{i}' if row['reached'] else 'one_line'
        print(f"""theorem position{i} : Certified ({row['time']}) {row['minimum']} {row['maximum']} := by
  apply {rule} excluded{i} <;> norm_num
#print axioms position{i}""")
    print('end FrontCalculations')
def rate_input(text):
    try:return Q(text)
    except (ZeroDivisionError,ValueError) as error:
        raise argparse.ArgumentTypeError('Use a finite decimal or a fraction with nonzero denominator.') from error

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('times',nargs='*',type=rate_input)
    parser.add_argument('--lean',action='store_true',help='Write Lean witnesses and spatial inequalities.')
    opts=parser.parse_args()
    if any(t<0 for t in opts.times):parser.error('Use nonnegative times.')
    rows=[locate(t) for t in (opts.times or [Q(10**i)for i in range(3,9)])]
    if opts.lean:emit(rows)
    else:print(json.dumps(rows,indent=1))
