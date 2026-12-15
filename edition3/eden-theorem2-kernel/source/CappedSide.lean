import StaticModel
import ExpBudget
import MirrorLine
import T2Crossing

/-! The exceptional set only records a discrepancy of capped passage times. -/
open Set MeasureTheory Real Filter ProbabilityTheory EdenAxis EdenMirror EdenGammaPaths
noncomputable section
namespace EdenT2
local instance : IsProbabilityMeasure EdenAxis.law :=
  OAI.PlanarFPP.exponentialProductLaw_environment.probability
set_option autoImplicit false
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192


def miss (m H : ℕ) (u : ℝ) : Set Sample := {w | min u (U m H w) ≠ min u (line m w)}
def risk (H : ℕ) (u : ℝ) : ℝ := 2 * exp (13728496/10000000 * u - H * log (100/59))

lemma miss_meas (m H : ℕ) (u : ℝ) : MeasurableSet (miss m H u) :=
  (measurableSet_eq_fun (measurable_const.min (U_meas m H))
    (measurable_const.min (line_measurable m))).compl

lemma miss_bound (m H : ℕ) (u : ℝ) : law.real (miss m H u) ≤ risk H u := by
  refine le_trans (measureReal_mono ?_) (EdenTails.any_height_early H u)
  intro w h
  by_contra outside
  exact h (min_U_eq m H w u outside)

theorem capped_int {X : Sample → ℝ} (hm : Measurable X) (hn : ∀ w, 0 ≤ X w) {u : ℝ}
    (hu : 0 ≤ u) : Integrable (fun w ↦ min u (X w)) law := by
  refine Integrable.of_bound (measurable_const.min hm).aestronglyMeasurable u ?_
  filter_upwards with w
  rw [Real.norm_eq_abs,abs_of_nonneg (le_min hu (hn _))]
  exact min_le_left _ _

theorem cap_exp {X : Sample → ℝ} (hm : Measurable X) {η : ℝ} (hp : 0 ≤ η) (u : ℝ) :
    Integrable (fun w ↦ exp (η*min u (X w))) law := by
  refine Integrable.of_bound (measurable_const.mul (measurable_const.min hm)).exp.aestronglyMeasurable
    (exp (η*u)) ?_
  filter_upwards with w
  rw [Real.norm_eq_abs,abs_of_pos (exp_pos _)]
  exact exp_le_exp.mpr (mul_le_mul_of_nonneg_left (min_le_left _ _) hp)


theorem clipped_side (m H : ℕ) {η u Q Q' : ℝ} (hp : 0 ≤ η)
    (bound : (∫ w, exp (η*min u (line m w)) ∂law) ≤ exp Q)
    (budget : exp Q + exp (η*u) * risk H u ≤ exp Q') :
    Budget (fun w ↦ η*min u (U m H w)) Q' := by
  have mag := cap_exp (U_meas m H) hp u
  refine ⟨measurable_const.mul (measurable_const.min (U_meas m H)),mag,?_⟩
  let extra := (miss m H u).indicator (fun _ ↦ exp (η*u))
  have hi : Integrable extra law := (integrable_const _).indicator (miss_meas _ _ _)
  have old := cap_exp (line_measurable m) hp u
  have cmp (w : Sample) :
      exp (η*min u (U m H w)) ≤ exp (η*min u (line m w)) + extra w := by
    by_cases hw : w ∈ miss m H u
    · rw [show extra w = exp (η*u) from Set.indicator_of_mem hw _]
      exact (exp_le_exp.mpr (mul_le_mul_of_nonneg_left (min_le_left _ _) hp)).trans
        (le_add_of_nonneg_left (exp_pos _).le)
    · have eq : min u (U m H w) = min u (line m w) := not_ne_iff.mp hw
      rw [eq,show extra w = 0 from Set.indicator_of_notMem hw _,add_zero]
  have tmp := integral_mono mag (old.add hi) cmp
  simp only [Pi.add_apply] at tmp
  rw [integral_add old hi] at tmp
  refine tmp.trans ((add_le_add bound ?_).trans budget)
  unfold extra
  rw [integral_indicator_const _ (miss_meas _ _ _),smul_eq_mul,mul_comm]
  exact mul_le_mul_of_nonneg_left (miss_bound _ _ _) (exp_pos _).le

lemma clipped_neg (m H : ℕ) {u z a : ℝ} (hu : 0 ≤ u) (hz : 0 ≤ z)
    (bound : (∫ w, min u (line m w) ∂law) ≤ a) :
    exp (-z*a) - exp (-z*u) - risk H u ≤ (∫ w, exp (-z*U m H w) ∂law) := by
  have int := capped_int (line_measurable m) (line_nonneg m) hu
  have hi : Integrable (fun w ↦ exp (-z*min u (line m w))) law := by
    refine Integrable.of_bound ((measurable_const.mul
      (measurable_const.min (line_measurable m))).exp.aestronglyMeasurable) 1 ?_
    filter_upwards with w
    rw [Real.norm_eq_abs,abs_of_pos (exp_pos _),exp_le_one_iff]
    exact mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hz) (le_min hu (line_nonneg _ _))
  let extra := (miss m H u).indicator (fun _ ↦ (1:ℝ))
  have he : Integrable extra law := (integrable_const _).indicator (miss_meas _ _ _)
  have ug := (U_moments m H).exp_integrable (show -z < 1 by linarith)
  have sum := (ug.add he).add (integrable_const (exp (-z*u)))
  have cmp (w : Sample) :
      exp (-z*min u (line m w)) ≤ exp (-z*U m H w) + extra w + exp (-z*u) := by
    by_cases hw : w ∈ miss m H u
    · rw [show extra w = 1 from Set.indicator_of_mem hw _]
      have h := exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg
        (neg_nonpos.mpr hz) (le_min hu (line_nonneg m w)))
      exact h.trans ((le_add_of_nonneg_left (exp_pos _).le).trans (le_add_of_nonneg_right
        (exp_pos _).le))
    have eq : min u (U m H w) = min u (line m w) := not_ne_iff.mp hw
    rw [← eq,show extra w = 0 from Set.indicator_of_notMem hw _,add_zero,min_def]
    split
    · exact le_add_of_nonneg_left (exp_pos _).le
    · exact le_add_of_nonneg_right (exp_pos _).le
  have e := (jensen_neg hz int hi bound).trans (integral_mono hi sum cmp)
  have joint : Integrable (fun w ↦ exp (-z*U m H w)+extra w) law := ug.add he
  simp only [Pi.add_apply] at e
  rw [integral_add joint (integrable_const _),integral_add ug he,
    integral_const,probReal_univ,one_smul] at e
  have extra_sum : (∫ w, extra w ∂law) = law.real (miss m H u) := by
    unfold extra
    rw [integral_indicator_const _ (miss_meas m H u), smul_eq_mul,mul_one]
  rw [extra_sum] at e
  linarith only [e,miss_bound m H u]

#print axioms EdenT2.clipped_neg
#print axioms EdenT2.clipped_side

end EdenT2
end

