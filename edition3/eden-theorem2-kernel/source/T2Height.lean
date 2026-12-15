import T2Rotate
import T2Early

/-! The two vertical exits in paper (5) are controlled on the same
product field. The line infima below range over all integer columns. -/
noncomputable section
namespace EdenTails
open OAI.PlanarFPP MeasureTheory Filter Set EdenAxis
local instance : IsProbabilityMeasure EdenAxis.law := exponentialProductLaw_environment.probability
set_option maxHeartbeats 2400000
set_option maxRecDepth 8192

theorem height_early (H : ℕ) (t : ℝ) :
    EdenAxis.law.real {w |
      (⨅ x : ℤ, passageTime (weights w) 0 (x,(H:ℤ))) ≤ t ∨
      (⨅ x : ℤ, passageTime (weights w) 0 (x,-(H:ℤ))) ≤ t} ≤
      2 * Real.exp (13728496/10000000*t - (H:ℝ)*Real.log (100/59)) := by
  let A (b : Bool) := {w : Sample | (⨅ x : ℤ,
      passageTime (weights w) 0 (x,Turn.row b H)) ≤ t}
  have side (b : Bool) : EdenAxis.law.real (A b) ≤
      Real.exp (13728496/10000000*t - (H:ℝ)*Real.log (100/59)) :=
    (Turn.row_le b H t).trans (line_early H t)
  change EdenAxis.law.real (A false ∪ A true) ≤ _
  rw [two_mul]
  exact (measureReal_union_le ..).trans (add_le_add (side false) (side true))

theorem height_569100 :
    EdenAxis.law.real {w |
      (⨅ x : ℤ, passageTime (weights w) 0 (x,(569100:ℤ))) ≤ 218700 ∨
      (⨅ x : ℤ, passageTime (weights w) 0 (x,-(569100:ℤ))) ≤ 218700} ≤ 6/10^15 := by
  have h := (height_early 569100 218700)
  simp only [Nat.cast_ofNat] at h
  exact h.trans ((mul_le_mul_of_nonneg_left height_exp (by norm_num : (0:ℝ) ≤ 2)).trans (by norm_num))

theorem measurable_row (y : ℤ) :
    Measurable (fun w : Sample ↦ ⨅ x : ℤ, passageTime (weights w) 0 (x,y)) :=
  Measurable.iInf (fun x : ℤ ↦ measurable_passageTime
    (τ := fun e w ↦ weights w e) (fun e ↦ measurable_const.max (measurable_pi_apply e)) 0 (x,y))

end EdenTails
end

#check EdenTails.height_early
#print axioms EdenTails.height_early
#print axioms EdenTails.height_569100
#print axioms EdenTails.measurable_row
