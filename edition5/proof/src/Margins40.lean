import Million40

/-! Individual tail and window probabilities, using the literal product law.
No independence between line and point hitting times is required. -/
noncomputable section
namespace EdenForty.Million
open MeasureTheory IndependentAxis
set_option autoImplicit false
set_option maxHeartbeats 2000000
local instance : IsProbabilityMeasure IndependentAxis.law := IndependentAxis.probability

theorem four_tails_of_lower (lo : 400150651079/10^12 < EdenAxis.mu) :
    law.real {w | line 1000000 w < 395000} ≤ 8000000 * (1/2^48) ∧
    law.real {w | 418000 < passage 1000000 w} ≤ 1564/100000000 ∧
    law.real {w | line 1000000 w < 389600} ≤ 8000000 * (1/2^204) ∧
    law.real {w | 425250 < passage 1000000 w} ≤ 1/2^180 := by
  refine ⟨?_,?_,?_,?_⟩
  · rw [IndependentAxis.pair 1000000 (fun l _ ↦ l < 395000)]
    exact early395 lo
  · rw [IndependentAxis.pair 1000000 (fun _ x ↦ 418000 < x)]
    exact Eden897.slow_one Eden897.upper
  · rw [IndependentAxis.pair 1000000 (fun l _ ↦ l < 389600)]
    exact early389 lo
  · rw [IndependentAxis.pair 1000000 (fun _ x ↦ 425250 < x)]
    exact late425

theorem marginals {n : ℕ} {a b p : ℝ}
    (h : p ≤ law.real {w | a ≤ line n w ∧ line n w ≤ passage n w ∧ passage n w ≤ b}) :
    p ≤ law.real {w | a ≤ line n w ∧ line n w ≤ b} ∧
    p ≤ law.real {w | a ≤ passage n w ∧ passage n w ≤ b} := by
  constructor
  · refine h.trans (measureReal_mono ?_)
    exact fun _ t ↦ ⟨t.1, t.2.1.trans t.2.2⟩
  · refine h.trans (measureReal_mono ?_)
    exact fun _ t ↦ ⟨t.1.trans t.2.1, t.2.2⟩

theorem windows_of_lower (lo : 400150651079/10^12 < EdenAxis.mu) :
    (99998433/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧ line 1000000 w ≤ 418000} ∧
     99998433/100000000 ≤ law.real {w | 395000 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000}) ∧
    (1-1/10^54 ≤ law.real {w | 389600 ≤ line 1000000 w ∧ line 1000000 w ≤ 425250} ∧
     1-1/10^54 ≤ law.real {w | 389600 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250}) :=
  ⟨marginals (narrow lo),marginals (wide lo)⟩

end EdenForty.Million
#check EdenForty.Million.four_tails_of_lower
#check EdenForty.Million.windows_of_lower
#print axioms EdenForty.Million.four_tails_of_lower
#print axioms EdenForty.Million.windows_of_lower
