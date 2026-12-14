import RateModel
import RateLog

/-! A direct mean bound. The same Laplace envelope gives the logarithmic
cutoff itself by Jensen's inequality, without rounding it before taking a limit. -/
namespace EdenVerify
open EdenAxis EdenLower.IntScan OAI OAI.PlanarFPP MeasureTheory Filter
local instance : IsProbabilityMeasure EdenAxis.law :=
  exponentialProductLaw_environment.probability

theorem line_mean_cutoff (n : ℕ)
    (laplace : (∫ w, Real.exp (-EdenRational.rate * line n w) ∂EdenAxis.law) ≤ (59/100:ℝ)^n) :
    EdenRational.theta * n ≤ (∫ w, point n w ∂EdenAxis.law) * EdenRational.rate := by
  have hi : Integrable (line n) EdenAxis.law := by
    refine (point_integrable n).mono' (line_measurable n).aestronglyMeasurable ?_
    filter_upwards with w
    rw [Real.norm_eq_abs, abs_of_nonneg (line_nonneg n w)]
    exact cover n w
  have j := convexOn_exp.map_integral_le (f := fun w ↦ -EdenRational.rate * line n w)
    Real.continuous_exp.continuousOn isClosed_univ
    (Eventually.of_forall (fun _ ↦ Set.mem_univ _)) (hi.const_mul _)
    (EdenLower.discount_integrable (line_measurable n) (line_nonneg n))
  rw [integral_const_mul] at j
  have h := j.trans laplace
  have eq : (59/100:ℝ)^n = Real.exp (-(n * EdenRational.theta)) := by
    rw [EdenRational.theta, Real.exp_neg, Real.exp_nat_mul,
      Real.exp_log (by norm_num : (0:ℝ) < 100/59), ← inv_pow]
    norm_num
  rw [eq, Real.exp_le_exp] at h
  have cmp := mul_le_mul_of_nonneg_left (integral_mono hi (point_integrable n) (cover n))
    (show 0 ≤ EdenRational.rate by norm_num [EdenRational.rate])
  linarith only [h, cmp]

theorem cutoff_of_check (g f R : ITables) (lo : checkAll g f R = true) :
    Real.log (100/59) / (13728496/10000000) ≤
      actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) := by
  have low := EdenLower.input_of_scan _ _ _ _ (scan_of_check g f R lo)
    (EdenLower.mirror_even _) (EdenResult.geometry _ _ _)
  have lap := laplace_of_short (EdenLower.lower_estimate _ low)
  change EdenRational.theta / EdenRational.rate ≤ mu
  rw [show mu = CompanionFPP.directionalMeanConstant axis from
    CompanionFPP.timeSeminorm_embed axis]
  apply ge_of_tendsto (CompanionFPP.meanPassageSequence_tendsto axis)
  filter_upwards [eventually_ge_atTop (1:ℕ)] with n hn
  rw [le_div_iff₀ (show (0:ℝ) < n from Nat.cast_pos.mpr hn), div_mul_eq_mul_div,
    div_le_iff₀ (show 0 < EdenRational.rate by norm_num [EdenRational.rate]), ← point_mean]
  exact line_mean_cutoff n (lap n)

theorem precise_lower (g f R : ITables) (lo : checkAll g f R = true) :
    384333973715964/1000000000000000 < actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) :=
  lt_of_lt_of_le log_bracket.1 (cutoff_of_check g f R lo)

end EdenVerify
#check EdenVerify.cutoff_of_check
#check EdenVerify.precise_lower
#print axioms EdenVerify.line_mean_cutoff
#print axioms EdenVerify.cutoff_of_check
#print axioms EdenVerify.precise_lower
