import RationalLimit
import AxialSource

/-! Axial extraction from the compiled proof in AxialSource.lean.
No comparison inequalities are postulated globally. -/
open OAI OAI.PlanarFPP Filter Set MeasureTheory ProbabilityTheory
open scoped Topology
noncomputable section
namespace EdenAxis

abbrev Sample := Edge → ℝ
abbrev law : Measure Sample := exponentialProductLaw
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability
def axis : Vertex := (1,0)
def mu : ℝ := actualSourceTimeConstant (latticeEmbed axis)

/-- Total nonnegative representative on all configurations.
It agrees with the unmodified edge weights simultaneously almost surely. -/
def weights (w : Sample) (e : Edge) : ℝ := max 0 (w e)
def point (n : ℕ) (w : Sample) : ℝ := passageTime (weights w) 0 (n • axis)
def line (n : ℕ) (w : Sample) : ℝ :=
  ⨅ y : ℤ, passageTime (weights w) 0 (n,y)

theorem ae_weights : ∀ᵐ w ∂law, weights w = w := by
  filter_upwards [exponentialProductLaw_environment.ae_positive] with w hw
  exact funext fun e => max_eq_right (hw e).le

theorem axis_scale (n : ℕ) : n • axis = ((n:ℤ),0) := by
  ext <;> simp [axis]

theorem conv :
    ∀ᵐ w ∂law, Tendsto (fun n : ℕ => point n w / n) atTop (𝓝 mu) := by
  filter_upwards [ae_weights, actualSourceTimeConstant_lattice_limits
    exponentialProductLaw_environment] with w hw h
  simpa only [point,hw,mu] using h axis

theorem cover (n : ℕ) (w : Sample) : line n w ≤ point n w := by
  unfold line point
  rw [axis_scale]
  apply ciInf_le
  refine ⟨0, ?_⟩
  rintro _ ⟨y,rfl⟩
  exact passageTime_nonneg _ (fun _ => le_max_left _ _) _ _

theorem line_nonneg (n : ℕ) (w : Sample) : 0 ≤ line n w := by
  apply le_ciInf
  exact fun _ => passageTime_nonneg _ (fun _ => le_max_left _ _) _ _

theorem line_measurable (n : ℕ) : Measurable (line n) := by
  unfold line
  exact Measurable.iInf (fun y : ℤ => measurable_passageTime
    (τ := fun e w => weights w e)
    (fun e => measurable_const.max (measurable_pi_apply e)) 0 (n,y))

theorem from_early
    (early : ∀ n : ℕ, law.real {w | line n w ≤ EdenRational.lower * n} ≤
      Real.exp ((EdenRational.rate * EdenRational.lower - EdenRational.theta)*n)) :
    3843339737/10000000000 ≤ mu :=
  EdenRational.from_early law point line mu conv cover early

/-- Literal specialization of the historical theorem. -/
theorem interval
    (early : ∀ n : ℕ, law.real {w | line n w ≤ EdenRational.lower * n} ≤
      Real.exp ((EdenRational.rate * EdenRational.lower - EdenRational.theta)*n))
    (overhead : ℝ)
    (blocks : ∀ n : ℕ, mu*(n+4) ≤ overhead+n*(435934447/1000000000)) :
    3843339737/10000000000 ≤ mu ∧ mu ≤ 435934447/1000000000 :=
  EdenRational.interval law point line mu conv cover early overhead blocks

theorem early_of_laplace
    (laplace : ∀ n : ℕ,
      (∫ w, Real.exp (-EdenRational.rate * line n w) ∂law) ≤ (59/100:ℝ)^n)
    (n : ℕ) :
    law.real {w | line n w ≤ EdenRational.lower * n} ≤
      Real.exp ((EdenRational.rate * EdenRational.lower - EdenRational.theta)*n) := by
  let c := EdenRational.rate
  let a := EdenRational.lower
  let f (w : Sample) := Real.exp (-c * line n w)
  let t := Real.exp (-c * (a*n))
  have hc : 0 < c := by norm_num [c,EdenRational.rate]
  have ht : 0 < t := Real.exp_pos _
  have f0 : 0 ≤ᵐ[law] f := Eventually.of_forall fun _ => (Real.exp_pos _).le
  have fi : Integrable f law := by
    refine Integrable.of_bound ((measurable_const.mul (line_measurable n)).exp.aestronglyMeasurable) 1 ?_
    filter_upwards with w
    change ‖Real.exp (-c * line n w)‖ ≤ 1
    rw [Real.norm_eq_abs,abs_of_pos (Real.exp_pos _),Real.exp_le_one_iff]
    exact mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hc.le) (line_nonneg n w)
  have he : {w | line n w ≤ a * n} ⊆ {w | t ≤ f w} := by
    intro w hw
    exact Real.exp_le_exp.mpr (mul_le_mul_of_nonpos_left hw (neg_nonpos.mpr hc.le))
  have key := mul_meas_ge_le_integral_of_nonneg f0 fi t
  have hh : Real.exp ((c*a-EdenRational.theta)*n)*t = (59/100:ℝ)^n := by
    unfold t EdenRational.theta
    rw [← Real.exp_add, show (c*a-Real.log (100/59))*n + -c*(a*n) =
        -(n * Real.log (100/59)) by ring, Real.exp_neg, Real.exp_nat_mul,
        Real.exp_log (by norm_num : (0:ℝ)<100/59), ← inv_pow]
    norm_num
  apply (mul_le_mul_iff_left₀ ht).mp
  change _ ≤ Real.exp ((c*a-EdenRational.theta)*n)*t
  rw [hh,mul_comm]
  exact ((mul_le_mul_of_nonneg_left (measureReal_mono he) ht.le).trans key).trans (laplace n)

theorem point_integrable (n : ℕ) : Integrable (point n) law := by
  have hm : MeasurePreserving companionWeights law CompanionFPP.environmentLaw :=
    ⟨measurable_companionWeights exponentialProductLaw_environment.measurable,
     exponentialProductLaw_environment.companionLaw⟩
  have h := CompanionFPP.integrable_passageTime 0 (n • axis)
  refine ((hm.integrable_comp h.aestronglyMeasurable).mpr h).congr ?_
  filter_upwards [ae_weights] with ω hw
  exact (companion_passageTime_eq ω 0 (n • axis)).trans (by rw [point,hw])

theorem point_mean (n : ℕ) :
    (∫ w, point n w ∂law) = CompanionFPP.meanPassageSequence axis n := by
  have he : CompanionFPP.scaleVertex n axis = n • axis := by
    ext <;> simp [CompanionFPP.scaleVertex,nsmul_eq_mul]
  have hm : MeasurePreserving companionWeights law CompanionFPP.environmentLaw :=
    ⟨measurable_companionWeights exponentialProductLaw_environment.measurable,
     exponentialProductLaw_environment.companionLaw⟩
  unfold CompanionFPP.meanPassageSequence
  rw [he, ← hm.map_eq, integral_map hm.measurable.aemeasurable
    (CompanionFPP.measurable_passageTime 0 (n • axis)).aestronglyMeasurable]
  apply integral_congr_ae
  filter_upwards [ae_weights] with ω hw
  rw [point,hw,companion_passageTime_eq]

theorem mu_le_mean (n : ℕ) :
    mu * (n:ℝ) ≤ ∫ w, point n w ∂law := by
  rw [point_mean]
  have hid : mu = CompanionFPP.directionalMeanConstant axis :=
    CompanionFPP.timeSeminorm_embed axis
  rw [hid]
  by_cases hn : n=0
  · simpa [hn] using CompanionFPP.meanPassageSequence_nonneg axis n
  exact (le_div_iff₀ (show (0:ℝ)<n by exact_mod_cast Nat.pos_of_ne_zero hn)).mp
    ((CompanionFPP.meanPassageSequence_subadditive axis).lim_le_div
      (CompanionFPP.meanPassageSequence_bddBelow axis) hn)

/-- For each block length, an O(sqrt k) correction is sufficient.
Only perfect-square repetition counts k=j² are used. -/
theorem blocks_of_finite (b overhead : ℝ)
    (finite : ∀ n : ℕ, ∃ H : ℝ, ∀ j : ℕ, 0 < j →
      (∫ w, point (j^2*(n+4)) w ∂law) ≤
        (j:ℝ)^2*(overhead+n*b) + H*j) (n : ℕ) :
    mu*(n+4) ≤ overhead+n*b := by
  obtain ⟨H,h⟩ := finite n
  by_contra! contra
  set gap := mu*(n+4) - (overhead+n*b)
  have hp : 0 < gap := sub_pos.mpr contra
  obtain ⟨k,hk⟩ := exists_nat_gt (H/gap)
  let j := k+1
  have hj : (0:ℝ)<j := by positivity
  have strict : H < j*gap := (div_lt_iff₀ hp).mp (lt_trans hk (by simp [j]))
  have hmul := mul_lt_mul_of_pos_left strict hj
  have he := (mu_le_mean (j^2*(n+4))).trans (h j (by simp [j]))
  push_cast at he
  unfold gap at hmul
  linarith only [hmul,he]

/-- Concrete target with only Laplace and finite block-mean obligations. -/
theorem current_interval
    (laplace : ∀ n : ℕ,
      (∫ w, Real.exp (-EdenRational.rate * line n w) ∂law) ≤ (59/100:ℝ)^n)
    (overhead : ℝ)
    (finite : ∀ n : ℕ, ∃ H : ℝ, ∀ j : ℕ, 0 < j →
      (∫ w, point (j^2*(n+4)) w ∂law) ≤
        (j:ℝ)^2*(overhead+n*(434953314/1000000000)) + H*j) :
    3843339737/10000000000 ≤ mu ∧ mu ≤ 434953314/1000000000 :=
  ⟨from_early (early_of_laplace laplace),
   EdenTilt.discard_overhead mu _ overhead (blocks_of_finite _ _ finite)⟩

theorem strict_interval
    (laplace : ∀ n : ℕ,
      (∫ w, Real.exp (-EdenRational.rate * line n w) ∂law) ≤ (59/100:ℝ)^n)
    (overhead : ℝ)
    (finite : ∀ n : ℕ, ∃ H : ℝ, ∀ j : ℕ, 0 < j →
      (∫ w, point (j^2*(n+4)) w ∂law) ≤
        (j:ℝ)^2*(overhead+n*(434953314/1000000000)) + H*j) :
    1153/3000 < mu ∧ mu < 87/200 := by
  obtain ⟨hl,hu⟩ := current_interval laplace overhead finite
  exact ⟨EdenRational.simple_lower mu hl,hu.trans_lt (by norm_num)⟩

end EdenAxis
end
