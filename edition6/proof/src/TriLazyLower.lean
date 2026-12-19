import TriLazyPhysical
import TriRoute
import SepPrice

/-! An independent scalar endpoint for the original separated windows.
The raw prices, tariff and error budget are unchanged. -/
noncomputable section
namespace EdenTri.LazyHeat
open Paid Cash EdenSkew Real GridFee
set_option autoImplicit false
set_option maxHeartbeats 7000000
set_option maxRecDepth 18000

def frame : Grid := ⟨3149658153,1179755,by decide +kernel⟩
def speed : ℝ := 4279492819507716305275647733993650481/1717986918400000000000000000000000000

theorem fixed_start : EdenTri.price G (List.replicate (31496581530+1) ground) ≤ 187887 := by
  refine initial growth stencilLaw flat ?_ 31496581530 (by decide +kernel)
    (by decide +kernel) (by norm_num) ?_
  · rw [variance_law]
    norm_num
  · norm_num [elapsed]

theorem paid (w : GridFee.Windows) (L : ℕ) (len : L≤31496581530) :
    ((L:ℝ)-187887)/speed ≤ EdenPlane.crossing 15748290765 L := by
  have tests := Clip.pair_from_window Paid.trans Paid.mono Cash.low
    (by norm_num [GridFee.fee]) (by norm_num [GridFee.fee,beta,eps]) w
  refine cross_of_initial growth floor_support glue (accounting glue) EndPrice.ends
    (profit false) tests (by norm_num [GridFee.fee]) len (by norm_num [speed]) ?_ fixed_start
  norm_num [v01_eq,edgeFee,GridFee.fee,speed,eps]

theorem lower (w : GridFee.Windows) : (401430268786:ℝ)/10^12 ≤ EdenAxis.mu := by
  let u : ℝ := 1/39632
  let a : ℝ := 401430268786/10^12
  have logBound := EdenFitted.Rate.log_lb (x := u) (by unfold u; norm_num)
  have lg : 0 ≤ log (1+u) := log_nonneg (by unfold u; norm_num)
  have x := paid w 12597452857 (by decide +kernel)
  have y := paid w 12598632612 (by decide +kernel)
  have ax : a*u*frame.L + EdenSkew.cap ≤ EdenSkew.horizontal frame u := by
    change a*u*((12597452857:ℕ):ℝ)+EdenSkew.cap ≤
      log (1+u) * EdenPlane.crossing 15748290765 12597452857
    refine le_trans ?_ (mul_le_mul logBound x ?_ lg)
    all_goals norm_num [u,a,EdenSkew.cap,EdenFitted.Rate.odd3,Finset.sum_range_succ,speed]
  have ay : a*u*frame.L + EdenSkew.cap + gap ≤ EdenSkew.vertical frame u := by
    change a*u*((12597452857:ℕ):ℝ)+EdenSkew.cap+gap ≤
      log (1+u) * EdenPlane.crossing 15748290765 12598632612
    refine le_trans ?_ (mul_le_mul logBound y ?_ lg)
    all_goals norm_num [u,a,EdenSkew.cap,gap,EdenFitted.Rate.odd3,Finset.sum_range_succ,speed]
  have hu : 0 < u := by unfold u; norm_num
  have ha : 0 ≤ a*u := by unfold a; positivity
  have size : 40 ≤ a*u*(frame.L:ℝ) := by
    change 40 ≤ a*u*((12597452857:ℕ):ℝ)
    norm_num [u,a]
  have out := four hu ha size ax ay
  rw [mul_div_cancel_right₀ a hu.ne'] at out
  exact out

theorem improves (w : GridFee.Windows) : (40143:ℝ)/10^5 < EdenAxis.mu :=
  lt_of_lt_of_le (by norm_num) (lower w)

end EdenTri.LazyHeat
#check EdenTri.LazyHeat.fixed_start
#check EdenTri.LazyHeat.lower
#print axioms EdenTri.LazyHeat.fixed_start
#print axioms EdenTri.LazyHeat.paid
#print axioms EdenTri.LazyHeat.lower
#print axioms EdenTri.LazyHeat.improves
