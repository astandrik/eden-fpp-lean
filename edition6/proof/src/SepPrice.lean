import GainRound
import TrLower

/-! The unconditional implication for the separated price test.
The small slack in the scalar step is kept explicit. -/
noncomputable section
namespace EdenTri.GridFee
open Paid Cash EdenSkew Real
set_option autoImplicit false
set_option maxHeartbeats 6500000
set_option maxRecDepth 20000

def grid : Grid := ⟨3341378776,1215329,by decide +kernel⟩
def r : ℝ := 534937256427213589187861007490173107/214748364800000000000000000000000000

theorem paid {W : Two} (ends : EndTests G edge01 edgeFee)
    (credit : Profit W)
    (tests : PairTests G join01 W edge01 eps fee)
    (L : ℕ) (hl : L ≤ 33413787760) :
    ((L:ℝ)-242086)/r ≤ EdenPlane.crossing 16706893880 L := by
  refine cross growth floor_support glue (accounting glue) ends credit tests
    stencilLaw flat (by norm_num [fee]) hl (by norm_num [r]) ?_ (by norm_num) ?_
  · norm_num [v01_eq,edgeFee,fee,r,eps]
  · rw [variance_law]
    norm_num

theorem lower {W : Two} (ends : EndTests G edge01 edgeFee)
    (credit : Profit W)
    (tests : PairTests G join01 W edge01 eps fee) :
    (401428788382:ℝ)/10^12 ≤ EdenAxis.mu := by
  let s : ℝ := 1/40827
  let t : ℝ := 401428788382/10^12
  have h := EdenFitted.Rate.log_lb (x := s) (by unfold s; norm_num)
  have hl : 0 ≤ log (1+s) := log_nonneg (by unfold s; norm_num)
  have x := paid ends credit tests 13364299775 (by decide +kernel)
  have y := paid ends credit tests 13365515104 (by decide +kernel)
  have paidX : t*s*grid.L + cap ≤ EdenSkew.horizontal grid s := by
    change t*s*((13364299775:ℕ):ℝ)+cap ≤ log (1+s) * EdenPlane.crossing 16706893880 13364299775
    refine le_trans ?_ (mul_le_mul h x ?_ hl)
    all_goals norm_num [s,t,cap,EdenFitted.Rate.odd3,Finset.sum_range_succ,r]
  have paidY : t*s*grid.L + cap + gap ≤ EdenSkew.vertical grid s := by
    change t*s*((13364299775:ℕ):ℝ)+cap+gap ≤ log (1+s) * EdenPlane.crossing 16706893880 13365515104
    refine le_trans ?_ (mul_le_mul h y ?_ hl)
    all_goals norm_num [s,t,cap,gap,EdenFitted.Rate.odd3,Finset.sum_range_succ,r]
  have hs : 0 < s := by unfold s; norm_num
  have ht : 0 ≤ t*s := by unfold t s; positivity
  have size : 40 ≤ t*s*(grid.L:ℝ) := by
    change 40 ≤ t*s*((13364299775:ℕ):ℝ)
    norm_num [t,s]
  have z := four hs ht size paidX paidY
  rw [mul_div_cancel_right₀ t hs.ne'] at z
  exact z

def Windows : Prop :=
  ∀ (d : ℤ) (m n : ℕ), 0 ≤ d → d ≤ 16 → m ≤ 2 → n ≤ 2 →
    (d=0 → m≤n) → (d=16 → m=0) → Clip.PairWindow W eps fee d m n

theorem sharpen (w : Windows) :
    (401428788382:ℝ)/10^12 ≤ EdenAxis.mu :=
  lower EndPrice.ends (profit false) (Clip.pair_from_window Paid.trans Paid.mono Cash.low
    (by norm_num [fee]) (by norm_num [fee,beta,eps]) w)

theorem sought (w : Windows) : (401401002706:ℝ)/10^12 < EdenAxis.mu :=
  lt_of_lt_of_le (by norm_num) (sharpen w)
end EdenTri.GridFee
#print axioms EdenTri.GridFee.sharpen
#print axioms EdenTri.GridFee.sought
