import TriRoute
import TrFlat
import TrGlue
import TrInteger
import AnisoPrice

/-! Two exact prices for the same transitions. Each theorem states its own
remaining local tests. No numerical receipt is an assumption about a process. -/
noncomputable section
namespace EdenTri.Paid
open EdenSkew Real
set_option autoImplicit false
set_option maxHeartbeats 6500000
set_option maxRecDepth 20000

def edgeFee : ℝ := 8 / 10^6
def charge : ℝ := 190 / 10^6

namespace Sharp
def grid : Grid := ⟨1500000000,820680,by decide +kernel⟩
def r : ℝ := 124548851660420246831263217/50000000000000000000000000
def eps : ℝ := 1/50000000000000

theorem paid {W : Two} (ends : EndTests G edge01 edgeFee)
    (credit : Profit W)
    (tests : PairTests G join01 W edge01 eps charge)
    (L : ℕ) (hl : L ≤ 15000000000) :
    ((L:ℝ)-162205)/r ≤ EdenPlane.crossing 7500000000 L := by
  refine cross growth floor_support glue (accounting glue) ends credit tests
    stencilLaw flat (by norm_num [charge]) hl (by norm_num [r]) ?_ (by norm_num) ?_
  · norm_num [v01_eq,edgeFee,charge,r,eps]
  · rw [variance_law]
    norm_num

theorem lower {W : Two} (ends : EndTests G edge01 edgeFee)
    (credit : Profit W)
    (tests : PairTests G join01 W edge01 eps charge) :
    (40142337353:ℝ)/100000000000 ≤ EdenAxis.mu := by
  let s : ℝ := 1/27356
  let t : ℝ := 40142337353/100000000000
  have h := EdenFitted.Rate.log_lb (x := s) (by unfold s; norm_num)
  have hl : 0 ≤ log (1+s) := log_nonneg (by unfold s; norm_num)
  have x := paid ends credit tests 5999179320 (by decide +kernel)
  have y := paid ends credit tests 6000000000 (by decide +kernel)
  have paidX : t*s*grid.L + cap ≤ EdenSkew.horizontal grid s := by
    change t*s*((5999179320:ℕ):ℝ)+cap ≤ log (1+s) * EdenPlane.crossing 7500000000 5999179320
    refine le_trans ?_ (mul_le_mul h x ?_ hl)
    all_goals norm_num [s,t,cap,EdenFitted.Rate.odd3,Finset.sum_range_succ,r]
  have paidY : t*s*grid.L + cap + gap ≤ EdenSkew.vertical grid s := by
    change t*s*((5999179320:ℕ):ℝ)+cap+gap ≤ log (1+s) * EdenPlane.crossing 7500000000 6000000000
    refine le_trans ?_ (mul_le_mul h y ?_ hl)
    all_goals norm_num [s,t,cap,gap,EdenFitted.Rate.odd3,Finset.sum_range_succ,r]
  have hs : 0 < s := by unfold s; norm_num
  have ht : 0 ≤ t*s := by unfold t s; positivity
  have size : 40 ≤ t*s*(grid.L:ℝ) := by
    change 40 ≤ t*s*((5999179320:ℕ):ℝ)
    norm_num [t,s]
  have z := four hs ht size paidX paidY
  rw [mul_div_cancel_right₀ t hs.ne'] at z
  exact z
end Sharp

namespace Room
def grid : Grid := ⟨900000000,635700,by decide +kernel⟩
def r : ℝ := 124550726660420246831263217/50000000000000000000000000
def eps : ℝ := 1/20000000000000

theorem paid {W : Two} (ends : EndTests G edge01 edgeFee)
    (credit : Profit W)
    (tests : PairTests G join01 W edge01 eps charge)
    (L : ℕ) (hl : L ≤ 9000000000) :
    ((L:ℝ)-125646)/r ≤ EdenPlane.crossing 4500000000 L := by
  refine cross growth floor_support glue (accounting glue) ends credit tests
    stencilLaw flat (by norm_num [charge]) hl (by norm_num [r]) ?_ (by norm_num) ?_
  · norm_num [v01_eq,edgeFee,charge,r,eps]
  · rw [variance_law]
    norm_num

theorem lower {W : Two} (ends : EndTests G edge01 edgeFee)
    (credit : Profit W)
    (tests : PairTests G join01 W edge01 eps charge) :
    (4014099:ℝ)/10000000 ≤ EdenAxis.mu := by
  let s : ℝ := 1/21190
  let t : ℝ := 4014099/10000000
  have h := EdenFitted.Rate.log_lb (x := s) (by unfold s; norm_num)
  have hl : 0 ≤ log (1+s) := log_nonneg (by unfold s; norm_num)
  have x := paid ends credit tests 3599364300 (by decide +kernel)
  have y := paid ends credit tests 3600000000 (by decide +kernel)
  have paidX : t*s*grid.L + cap ≤ EdenSkew.horizontal grid s := by
    change t*s*((3599364300:ℕ):ℝ)+cap ≤ log (1+s) * EdenPlane.crossing 4500000000 3599364300
    refine le_trans ?_ (mul_le_mul h x ?_ hl)
    all_goals norm_num [s,t,cap,EdenFitted.Rate.odd3,Finset.sum_range_succ,r]
  have paidY : t*s*grid.L + cap + gap ≤ EdenSkew.vertical grid s := by
    change t*s*((3599364300:ℕ):ℝ)+cap+gap ≤ log (1+s) * EdenPlane.crossing 4500000000 3600000000
    refine le_trans ?_ (mul_le_mul h y ?_ hl)
    all_goals norm_num [s,t,cap,gap,EdenFitted.Rate.odd3,Finset.sum_range_succ,r]
  have hs : 0 < s := by unfold s; norm_num
  have ht : 0 ≤ t*s := by unfold t s; positivity
  have size : 40 ≤ t*s*(grid.L:ℝ) := by
    change 40 ≤ t*s*((3599364300:ℕ):ℝ)
    norm_num [t,s]
  have z := four hs ht size paidX paidY
  rw [mul_div_cancel_right₀ t hs.ne'] at z
  exact z
end Room

theorem target {W : Two} (ends : EndTests G edge01 edgeFee)
    (credit : Profit W)
    (tests : PairTests G join01 W edge01 Room.eps charge) :
    (401401002706:ℝ)/10^12 < EdenAxis.mu :=
  lt_of_lt_of_le (by norm_num) (Room.lower ends credit tests)
end EdenTri.Paid
#check EdenTri.Paid.Sharp.lower
#check EdenTri.Paid.Room.lower
#check EdenTri.Paid.target
#print axioms EdenTri.Paid.Sharp.paid
#print axioms EdenTri.Paid.Sharp.lower
#print axioms EdenTri.Paid.Room.paid
#print axioms EdenTri.Paid.Room.lower
#print axioms EdenTri.Paid.target
