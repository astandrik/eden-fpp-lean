import Mathlib.Analysis.Convex.Integral
import RectCharge

/-! Jensen, the deterministic sum over schedules, and the exact finite bound. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenAxis EdenGammaPaths
open scoped Topology
noncomputable section
namespace EdenRect
set_option autoImplicit false
set_option maxHeartbeats 2400000
set_option maxRecDepth 8192
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

open Real

theorem payment {L : ℕ} (hl : 0 < L) {s : ℝ} (hs : 0 < s) (k : ℕ) :
    -s * (∫ w, point (k*L) w ∂law) ≤
    k * log (8*L) + -log (1+s) * (k * (L * U L)) := by
  have it := point_integrable (k*L)
  have ie := (point_moments (k*L)).exp_integrable (by linarith : -s < 1)
  have cmp := convexOn_exp.map_integral_le continuous_exp.continuousOn isClosed_univ
      (Eventually.of_forall fun _ ↦ Set.mem_univ _) (it.const_mul (-s)) ie
  rw [integral_const_mul] at cmp
  have ig (f : Schedule L k) (_ : f ∈ Finset.univ) : Integrable (charge s f) law :=
    charge_integrable hs f
  apply exp_le_exp.mp
  refine cmp.trans ?_
  refine (integral_mono ie (integrable_finsetSum Finset.univ ig) (union_point hl hs)).trans ?_
  rw [integral_finsetSum _ ig, exp_add,exp_nat_mul,exp_log (by positivity : 0 < 8 * (L:ℝ))]
  refine (Finset.sum_le_card_nsmul _ _ _ (fun f _ => charge_bound hl hs f)).trans ?_
  rw [Finset.card_univ,schedule_count hl,nsmul_eq_mul]
  push_cast
  exact le_rfl

theorem ratio_lower {L : ℕ} (hl : 0 < L) {s : ℝ} (hs : 0 < s) {k : ℕ} (hk : 0 < k) :
    (log (1+s) * (L * U L) - log (8 * L)) / (s * L) ≤
    (∫ w, point (k*L) w ∂law) / ↑(k*L) := by
  rw [div_le_div_iff₀ (by positivity) (by positivity),Nat.cast_mul]
  have p := mul_le_mul_of_nonneg_right (payment hl hs k) (Nat.cast_nonneg (α := ℝ) L)
  linarith

theorem limit_means :
    Tendsto (fun n : ℕ ↦ (∫ w, point n w ∂law) / n) atTop (𝓝 mu) := by
  have e : mu = OAI.CompanionFPP.directionalMeanConstant axis :=
    OAI.CompanionFPP.timeSeminorm_embed axis
  simp_rw [point_mean,e]
  exact OAI.CompanionFPP.meanPassageSequence_tendsto axis

theorem rectangle_bound {L : ℕ} (hl : 0 < L) {s : ℝ} (hs : 0 < s) :
    (log (1+s) * (L * U L) - log (8 * L)) / (s * L) ≤ mu ∧ mu ≤ U L := by
  have h : Tendsto (fun k : ℕ => k*L) atTop atTop :=
    tendsto_atTop_mono (fun k => Nat.le_mul_of_pos_right k hl) tendsto_id
  refine ⟨ge_of_tendsto (limit_means.comp h) ?_, upper hl⟩
  filter_upwards [eventually_gt_atTop (0 : ℕ)] with k hk
  exact ratio_lower hl hs hk

end EdenRect
#print axioms EdenRect.payment
#print axioms EdenRect.rectangle_bound
#check EdenRect.rectangle_bound
