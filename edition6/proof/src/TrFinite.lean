import TrPlan
import TrAllowance
import TriClipFinite
import TriClipEnd

/-! All hypotheses here are finite tests on the literal data. -/
namespace EdenTri.Paid
open Cash Clip
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 13000

theorem mono : FirstMono W := ⟨Cash.blank false,Cash.before false⟩
theorem trans : ShiftProfit W := Cash.translation false

def Windows (eps : ℝ) : Prop :=
  ∀ (d : ℤ) (m n : ℕ), 0 ≤ d → d ≤ 16 → m ≤ 2 → n ≤ 2 →
    (d=0 → m≤n) → (d=16 → m=0) → PairWindow W eps charge d m n

theorem fixed {eps : ℝ} (h : 6*charge*beta ≤ eps) (test : Windows eps) :
    PairTests G join01 W edge01 eps charge :=
  pair_from_window trans mono Cash.low (by norm_num [charge]) h test

theorem lower_of_checks (ends : EndTests G edge01 edgeFee) (test : Windows Room.eps) :
    (401401002706:ℝ)/10^12 < EdenAxis.mu :=
  target ends (profit false) (fixed (by norm_num [Room.eps,charge,beta]) test)

theorem sharp_of_checks (ends : EndTests G edge01 edgeFee) (test : Windows Sharp.eps) :
    (40142337353:ℝ)/10^11 ≤ EdenAxis.mu := by
  rw [show (10:ℝ)^11 = 100000000000 by norm_num]
  exact Sharp.lower ends (profit false) (fixed (by norm_num [Sharp.eps,charge,beta]) test)

end EdenTri.Paid
#check EdenTri.Paid.lower_of_checks
#check EdenTri.Paid.sharp_of_checks
#print axioms EdenTri.Paid.lower_of_checks
#print axioms EdenTri.Paid.sharp_of_checks
