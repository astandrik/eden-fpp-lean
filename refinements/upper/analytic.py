"""Reproduce the scale change in the local mathematical modules. Retain the proven
geometric Bellman inequalities, nonnegativity, reflection and limit lemmas."""
from build import *
import fcntl
def original(m):
    f=A/'math'/(m+'.lean')
    rec=A/'receipts'/(m+'.json')
    assert sha(rec)==json.loads((A/'math.json').read_text())[m]
    assert sha(f)==json.loads(rec.read_text())['key']['source']
    return f.read_text()
def convert(s):
    return s.replace('namespace EdenCap','namespace Tight').replace('end EdenCap','end Tight').replace(
        '434953314','1739813255').replace('1000000000','4000000043')
def span(s,start,end):
    return s[s.index(start):s.index(end,s.index(start))].strip()+'\n'
def generate():
    header='''import BatchProof

/-! Scale-specific adaptation of the local CapRows through CapGroups.
Use integer prices 4W, advancement credit 4B−1, and unit cost 4S+43.
Original geometric, reflection and affine limit lemmas are imported unchanged. -/
open EdenCap (go drift Decreases go_range paired_decreases initial
  affine_limit remove_penalty vertical_penalty)
set_option maxHeartbeats 2400000
'''
    rows=original('CapRows')
    dr=original('CapDrift')
    loc=original('CapLocal')
    ini=original('CapInitial')
    ax=original('CapAxis')
    groups=original('CapGroups')
    parts=[rows[rows.index('namespace EdenCap'):],
           span(dr,'namespace EdenCap','def go'),span(dr,'def change','/-- At every step'),
           dr[dr.index('variable {σ'):],
           span(loc,'namespace EdenCap','def Decreases'),loc[loc.index('namespace Plan'):],
           span(ini,'namespace EdenCap','theorem climb'),ini[ini.index('theorem finish'):],
           span(ax,'namespace EdenCap','theorem affine_limit'),ax[ax.index('namespace Plan.Buffer'):],
           span(groups,'namespace EdenCap','theorem upper_of_target_groups'),'end EdenCap\n']
    new=header+'\n'+convert('\n'.join(parts))+'''
#print axioms Tight.Plan.falls
#print axioms Tight.Plan.Buffer.upper
#print axioms Tight.upper_of_groups
'''
    (D/'Scaled.lean').write_text(new)
    link=original('CapLink')
    custom='''import Scaled

namespace Tight
open EdenUpper OAI.PlanarFPP
open WideGeo (target rate move adv arrival Slots item)
open EdenCap (State siteOf price Active UniqueTargets successor mem_active successor_eq unique_active)

def PriceOK (w len : ℕ) (groups dst : ℕ → ℕ) (m : ℕ) : Prop :=
  (4000000043 : ℤ) + ∑ j ∈ Finset.range len,
    (rate (groups j) m : ℤ) *
      (4 * (price (dst j) (move (groups j) m) : ℤ) -
        (if adv (groups j) then (1739813255 : ℤ) else 0) - 4 * (price w m : ℤ)) ≤ 0

def weightOf {S : Set ℕ} (i : State S) : ℤ := 4 * (price i.1.val i.2.val : ℤ)

variable {S : Set ℕ} {len : ℕ} {groups dst : ℕ → ℕ}

'''
    new=custom+span(link,'def WordOK','abbrev State')+'\n'+convert(span(link,'theorem active_price','variable {ι'))
    new=new.replace('((price (dst j)','(4 * (price (dst j)').replace(' - (price i.1.val',' - 4 * (price i.1.val')
    new+='''
end Tight
#print axioms Tight.active_price
#print axioms Tight.upper_of_words
'''
    (D/'ScaledLink.lean').write_text(new)
def exclusive(names):
    with (D/'heavy.lock').open('a') as f:
        fcntl.flock(f,fcntl.LOCK_EX)
        for n in names:
            if not compile(n):sys.exit(1)
if __name__=='__main__':
    args=sys.argv[1:]
    if '--generate' in args:
        generate();args.remove('--generate')
    if args:exclusive(args)
