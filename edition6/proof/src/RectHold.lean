import UpperHold

/-! The exact mean recurrence, including initial states with several reached vertices.
First integrate the bounded truncations by the winner. Then remove both caps. -/
open MeasureTheory ProbabilityTheory Set Filter Real OAI.PlanarFPP
open AhlbergHoffman.Strict.Improvement.EntropyTensorization
open EdenTensor EdenRace
open scoped Topology
noncomputable section
namespace EdenRect
set_option autoImplicit false
set_option maxHeartbeats 2700000
set_option maxRecDepth 8192

variable {α : Type} [MeasurableSpace α] {P : Measure α} [IsProbabilityMeasure P]
    {X : α → ℝ}

theorem remove_cap (hi : Integrable X P) (hx : ∀ w, 0 ≤ X w) :
    Tendsto (fun n : ℕ => ∫ w, min (n:ℝ) (X w) ∂P) atTop (𝓝 (∫ w, X w ∂P)) := by
  apply tendsto_integral_of_dominated_convergence X
  · exact fun n => ((integrable_const (n:ℝ)).inf hi).aestronglyMeasurable
  · exact hi
  · intro n
    filter_upwards with w
    rw [Real.norm_eq_abs, abs_of_nonneg (le_min (Nat.cast_nonneg _) (hx w))]
    exact min_le_right _ _
  · filter_upwards with w
    refine tendsto_nhds_of_eventually_eq ?_
    filter_upwards [(tendsto_natCast_atTop_atTop (R := ℝ)).eventually
      (eventually_ge_atTop (X w))] with n hn
    exact min_eq_right hn

def truncated (P : Measure α) (X : α → ℝ) (n : ℕ) (t : ℝ) :=
  ∫ w, min (n:ℝ) (t + X w) ∂P

theorem trunc_mono (hi : Integrable X P) (n : ℕ) :
    Monotone (truncated P X n) := by
  intro x y hxy
  have bound (t : ℝ) : Integrable (fun w => min (n:ℝ) (t + X w)) P :=
    (integrable_const _).inf ((integrable_const _).add hi)
  exact integral_mono (bound x) (bound y) (fun _ => min_le_min le_rfl (by dsimp; linarith))

theorem expected_shift (hi : Integrable X P) (t : ℝ) :
    (∫ w, t + X w ∂P) = t + ∫ w, X w ∂P := by
  rw [integral_add (integrable_const t) hi, integral_const,probReal_univ,one_smul]

theorem hold_limit (hi : Integrable X P) (hx : ∀ w, 0 ≤ X w) {d : ℝ} (hd : 0 < d) :
    Tendsto (fun n : ℕ => ∫ t in Ioi (0:ℝ), exp (-d*t)*truncated P X n t) atTop
      (𝓝 (((1/d)+(∫ w, X w ∂P))/d)) := by
  obtain ⟨hb,he⟩ := EdenUpper.hold_value hd (∫ w, X w ∂P)
  rw [← he]
  apply tendsto_integral_of_dominated_convergence (fun t => exp (-d*t)*(t+(∫ w, X w ∂P)))
  · intro n
    exact (Measurable.mul (measurable_const.mul measurable_id).exp
      (trunc_mono hi n).measurable).aestronglyMeasurable
  · exact hb
  · intro n
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht
    have hp : 0 < t := ht
    have hn : 0 ≤ truncated P X n t := integral_nonneg fun w =>
      le_min (Nat.cast_nonneg _) (add_nonneg hp.le (hx w))
    rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (exp_pos _).le hn)]
    apply mul_le_mul_of_nonneg_left _ (exp_pos _).le
    rw [← expected_shift hi]
    have it : Integrable (fun w => t + X w) P := (integrable_const _).add hi
    exact integral_mono ((integrable_const (n:ℝ)).inf it) it (fun _ => min_le_right _ _)
  · filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht
    have hp : 0 < t := ht
    have it : Integrable (fun w => t + X w) P := (integrable_const _).add hi
    have e := remove_cap it (fun w => add_nonneg hp.le (hx w))
    rw [← expected_shift hi]
    exact e.const_mul _

end EdenRect
#print axioms EdenRect.hold_limit
