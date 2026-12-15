import PeakClosed
import T2Numbers

/-! Markov's inequality at any real cutoff on the original exponential field.
The checked lower certificate has a smaller rate than paper (1), so its
Laplace bound also applies at the original rate by monotonicity. -/
noncomputable section
namespace EdenTails
open OAI.PlanarFPP MeasureTheory Filter EdenAxis
local instance : IsProbabilityMeasure EdenAxis.law := exponentialProductLaw_environment.probability
set_option maxHeartbeats 2600000
set_option maxRecDepth 8192

theorem laplace_peak (n : ℕ) :
    (∫ w, Real.exp (-EdenPeak.newRate * line n w) ∂EdenAxis.law) ≤ (59/100:ℝ)^n := by
  have s := (Quinn.checkAll_iff6 ..).mp Quinn7463.checked
  have scan := s.scan
  refine EdenPeak.laplace42 _ scan.range (EdenPeak.profiles42 _ _ _ scan ?_) n
  rw [s.even_g, s.odd_f, s.even_R]
  change EdenPeak.Tie (Quinn.realCost6 (Quinn.pad6 Quinn7463.g) (Quinn.pad6 Quinn7463.f)
    (Quinn.pad6 Quinn7463.R))
  intro x hx t ht hb
  rw [Quinn.same_eq6]
  exact_mod_cast Quinn7463.same x hx t ht hb

theorem integrable_exp_line (n : ℕ) (c : ℝ) (hc : 0 ≤ c) :
    Integrable (fun w ↦ Real.exp (-c * line n w)) EdenAxis.law := by
  refine Integrable.of_bound ((measurable_const.mul (line_measurable n)).exp.aestronglyMeasurable) 1 ?_
  filter_upwards with w
  rw [Real.norm_eq_abs,abs_of_pos (Real.exp_pos _),Real.exp_le_one_iff]
  exact mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hc) (line_nonneg n w)

theorem laplace (n : ℕ) :
    (∫ w, Real.exp (-EdenRational.rate * line n w) ∂EdenAxis.law) ≤ (59/100:ℝ)^n := by
  have le : EdenPeak.newRate ≤ EdenRational.rate := by
    rw [EdenPeak.newRate_eq, EdenRational.rate]
    norm_num
  have hp := EdenPeak.newRate_pos
  refine (integral_mono (integrable_exp_line n _ (hp.le.trans le))
    (integrable_exp_line n _ hp.le) ?_).trans (laplace_peak n)
  intro w
  exact Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_right (neg_le_neg le) (line_nonneg n w))

theorem line_early (n : ℕ) (x : ℝ) :
    EdenAxis.law.real {w | line n w ≤ x} ≤
      Real.exp (13728496/10000000*x - (n:ℝ)*Real.log (100/59)) := by
  let c := EdenRational.rate
  let f (w : Sample) := Real.exp (-c * line n w)
  let t := Real.exp (-c * x)
  have hc : 0 < c := by norm_num [c, EdenRational.rate]
  have ht : 0 < t := Real.exp_pos _
  have f0 : 0 ≤ᵐ[EdenAxis.law] f := Eventually.of_forall fun _ ↦ (Real.exp_pos _).le
  have fi : Integrable f EdenAxis.law := integrable_exp_line n _ hc.le
  have he : {w | line n w ≤ x} ⊆ {w | t ≤ f w} := by
    intro w hw
    exact Real.exp_le_exp.mpr (mul_le_mul_of_nonpos_left hw (neg_nonpos.mpr hc.le))
  have key := mul_meas_ge_le_integral_of_nonneg f0 fi t
  have hh : Real.exp (c*x - (n:ℝ)*Real.log (100/59))*t = (59/100:ℝ)^n := by
    unfold t
    rw [← Real.exp_add, show c*x - (n:ℝ)*Real.log (100/59) + -c*x =
        -(n * Real.log (100/59)) by ring, Real.exp_neg, Real.exp_nat_mul,
        Real.exp_log (by norm_num : (0:ℝ)<100/59), ← inv_pow]
    norm_num
  apply (mul_le_mul_iff_left₀ ht).mp
  change _ ≤ Real.exp (c*x - (n:ℝ)*Real.log (100/59))*t
  rw [hh,mul_comm]
  exact ((mul_le_mul_of_nonneg_left (measureReal_mono he) ht.le).trans key).trans (laplace n)

theorem point_early (n : ℕ) (x : ℝ) :
    EdenAxis.law.real {w | point n w ≤ x} ≤
      Real.exp (13728496/10000000*x - (n:ℝ)*Real.log (100/59)) := by
  refine (measureReal_mono ?_).trans (line_early n x)
  exact fun w h ↦ (cover n w).trans h

theorem early326 :
    EdenAxis.law.real {w | line 1000000 w ≤ 384326} ≤ 17615828/10^12 := by
  refine (line_early _ _).trans ?_
  simpa only [Nat.cast_ofNat] using early_exp326

theorem early327 :
    EdenAxis.law.real {w | line 1000000 w ≤ 384327} ≤ 69522288/10^12 := by
  refine (line_early _ _).trans ?_
  simpa only [Nat.cast_ofNat] using early_exp327

theorem point_mean_lower : 3843339737/10000 ≤ ∫ w, point 1000000 w ∂EdenAxis.law := by
  have h : (384334085775197:ℝ)/1000000000000000 < EdenAxis.mu := EdenRevision.decimal_lower
  refine le_trans ?_ (mu_le_mean 1000000)
  norm_num only [Nat.cast_ofNat]
  linarith only [h]

end EdenTails
end
#check EdenTails.line_early
#check EdenTails.early326
#check EdenTails.early327
#check EdenTails.point_mean_lower
#print axioms EdenTails.laplace_peak
#print axioms EdenTails.laplace
#print axioms EdenTails.line_early
#print axioms EdenTails.point_early
#print axioms EdenTails.early326
#print axioms EdenTails.early327
#print axioms EdenTails.point_mean_lower
