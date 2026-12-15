import StaticModel
import ExpBudget

/-! Convexity combines the two reflected estimates without conditioning
on a chosen height. The capped side moments are multiplied by independence. -/
open Set MeasureTheory Real Filter ProbabilityTheory EdenAxis EdenMirror EdenGammaPaths
noncomputable section
namespace EdenT2
local instance : IsProbabilityMeasure EdenAxis.law :=
  OAI.PlanarFPP.exponentialProductLaw_environment.probability
set_option autoImplicit false
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192


theorem tilted_cost (m H : ℕ) {s t Q : ℝ} (hs : 0 ≤ s)
    (h1 : s < 1) (link : t = s/(1-s))
    (lim : exp (t*7) * (1 + H*(t*(5144/10000))) ≤ exp Q) :
    Budget (fun w ↦ s*point (2*m+6) w-(s+t)*U m H w) Q := by
  have hm : Measurable (fun w ↦ s*point (2*m+6) w-(s+t)*U m H w) :=
    (measurable_const.mul (point_meas _)).sub (measurable_const.mul (U_meas _ _))
  refine ⟨hm,?_,(weighted_upper m H hs h1 link).trans lim⟩
  have ht : 0 ≤ t := by rw [link];exact div_nonneg hs (sub_nonneg.mpr h1.le)
  refine ((point_moments (2*m+6)).exp_integrable h1).mono' hm.exp.aestronglyMeasurable ?_
  filter_upwards with w
  rw [Real.norm_eq_abs,abs_of_pos (exp_pos _)]
  exact exp_le_exp.mpr (sub_le_self _ (mul_nonneg (add_nonneg hs ht) (U_nonneg m H w)))

theorem two_sides (m H : ℕ) {s t Q : ℝ}
    (tilt : Budget (fun w ↦ s*point (2*m+6) w-(s+t)*U m H w) Q) :
    Budget (fun w ↦ s*point (2*m+6) w -
      (s+t)/2*(U m H w + U m H (reflect (2*m+6) w))) Q := by
  have other := tilt.reflect_input (reflect_preserving (2*m+6))
  have mixed := tilt.mix other (r := 1/2) (s := 1/2) (by norm_num) (by norm_num) (by norm_num)
  apply mixed.congr
  · intro w
    rw [point_reflect]
    ring
  · ring

theorem min_prob {A : Sample → ℝ} {η u Q : ℝ}
    (hb : Budget (fun w ↦ η*min u (A w)) Q) :
    law.real {w | u ≤ A w} ≤ exp (Q-η*u) :=
  hb.prob _ (fun _ hw ↦ (congrArg (fun x ↦ η*x) (min_eq_left hw)).symm.le)


theorem late_point (m H : ℕ) {η s t β Q J u : ℝ} (x : ℝ)
    (hs : 0 ≤ s) (h1 : s < 1) (link : t = s/(1-s))
    (hb : 0 ≤ β) (hb' : β ≤ 1) (match_tilt : β*((s+t)/2) = (1-β)*η)
    (lim : exp (t*7) * (1 + H*(t*(5144/10000))) ≤ exp J)
    (side : Budget (fun w ↦ η*min u (U m H w)) Q) :
    law.real {w | x ≤ point (2*m+6) w} ≤
      exp (β*J+(1-β)*(2*Q)-β*s*x) + 2*exp (Q-η*u) := by
  let V (w : Sample) := U m H (reflect (2*m+6) w)
  have right : Budget (fun w ↦ η*min u (V w)) Q :=
    side.reflect_input (reflect_preserving _)
  have prod := side.add right (U_indep m H)
  have avg := two_sides m H (tilted_cost m H hs h1 link lim)
  have mixed := avg.mix prod hb (sub_nonneg.mpr hb') (by ring)
  let A := {w | x ≤ point (2*m+6) w ∧ U m H w ≤ u ∧ V w ≤ u}
  have good : law.real A ≤ exp (β*J+(1-β)*(2*Q)-β*s*x) := by
    rw [two_mul]
    apply mixed.prob
    intro w hw
    obtain ⟨le,l,r⟩ := hw
    rw [min_eq_right l,min_eq_right r]
    have balance := congrArg (fun z ↦ z*(U m H w+V w)) match_tilt
    change β*s*x ≤ β*(s*point (2*m+6) w-(s+t)/2*(U m H w+V w)) +
      (1-β)*(η*U m H w + η*V w)
    linarith only [balance,mul_le_mul_of_nonneg_left le (mul_nonneg hb hs)]
  have split : {w | x ≤ point (2*m+6) w} ⊆
      A ∪ ({w | u ≤ U m H w} ∪ {w | u ≤ V w}) := by
    intro w hw
    by_cases h : u ≤ U m H w
    · exact .inr (.inl h)
    by_cases g : u ≤ V w
    · exact .inr (.inr g)
    exact .inl ⟨hw,le_of_not_ge h,le_of_not_ge g⟩
  apply (measureReal_mono split).trans
  apply (measureReal_union_le _ _).trans
  apply add_le_add good
  rw [two_mul]
  exact (measureReal_union_le _ _).trans (add_le_add (min_prob side) (min_prob right))

#print axioms EdenT2.late_point

end EdenT2
end

