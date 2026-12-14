import QPotential

/-! The finite realization is the original realization of the product field.
No Poisson-clock or independence hypothesis is added here. -/
noncomputable section
namespace Quinn
open EdenAxis EdenLower OAI OAI.PlanarFPP MeasureTheory Filter
open scoped Topology
local instance : IsProbabilityMeasure EdenAxis.law :=
  exponentialProductLaw_environment.probability
set_option maxHeartbeats 1500000

variable {ι : Type} [AddCommGroup ι] [Fintype ι] (u : ι) {S : Type} [Fintype S]

theorem discounted6 (g : Tables) (hg : Bounds g)
    (r : S → S → ℝ) (h : S → Profile ι) (n : ℕ)
    (T : S → ℝ) (nonneg : ∀ i j, 0 ≤ r i j)
    (loc : ∀ H, Charged u g H)
    (proj : ∀ i, ¬(∃ a, (n:ℤ) ≤ h i a) → ∀ f : Profile ι → ℝ,
      generator r (fun j ↦ f (h j)) i = wall u (h i) f)
    (upper : ∀ i, T i ≤ 1)
    (step : ∀ i, ¬(∃ a, (n:ℤ) ≤ h i a) → generator r T i = effective*T i)
    (i : S) :
    origin u g * T i ≤ q^n * V u g (h i) := by
  refine comparison r effective (fun j ↦ ∃ a, (n:ℤ) ≤ h j a)
    (fun j ↦ origin u g * T j) (fun j ↦ q^n * V u g (h j))
    rate_pos nonneg ?_ ?_ ?_ i
  · intro j hit
    exact (mul_le_of_le_one_right (origin_pos u g hg).le (upper j)).trans
      (origin_hit u g hg n (h j) hit)
  · intro j hj
    rw [generator_mul,step j hj]
    exact le_of_eq (by ring)
  · intro j hj
    rw [generator_mul r (q^n) (fun y ↦ V u g (h y))]
    have hq : 0 ≤ q^n := pow_nonneg (by norm_num [q]) _
    have bound := drift u g hg r h j (proj j hj) (loc (h j))
    exact (mul_le_mul_of_nonneg_left bound hq).trans (le_of_eq (by ring))

theorem integrable6 {Y : Sample → ℝ} (hm : Measurable Y) (hn : ∀ w, 0 ≤ Y w) :
    Integrable (fun w ↦ Real.exp (-effective * Y w)) EdenAxis.law := by
  refine Integrable.of_bound ((measurable_const.mul hm).exp.aestronglyMeasurable) 1 ?_
  filter_upwards with w
  rw [Real.norm_eq_abs,abs_of_pos (Real.exp_pos _),Real.exp_le_one_iff]
  exact mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr rate_pos.le) (hn w)

theorem short6 (g : Tables) (hg : Bounds g) (n k : ℕ)
    (loc : ∀ h, Charged u g h) (box : ∀ H, Realization u n k H) :
    (∫ w, Real.exp (-effective * shortTime false n k w) ∂EdenAxis.law) ≤ (59/100:ℝ)^n := by
  apply cancel_origin u g hg n
  intro H
  obtain ⟨m,i,r,h,Y,hstart,nonneg,meas,yn,path,race,proj⟩ := box H
  let T (s : Fin m) := ∫ w, Real.exp (-effective * Y s w) ∂EdenAxis.law
  have Ttop (j : Fin m) : T j ≤ 1 := by
    have le : T j ≤ ∫ _ : Sample, (1:ℝ) ∂EdenAxis.law := by
      exact integral_mono (integrable6 (meas j) (yn j)) (integrable_const _)
        (fun w ↦ Real.exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg
          (neg_nonpos.mpr rate_pos.le) (yn j w)))
    simpa using le
  have cover : (∫ w, Real.exp (-effective * shortTime false n k w) ∂EdenAxis.law)
      ≤ T i := by
    refine integral_mono (integrable6 (short_measurable false n k)
      (short_nonneg false n k)) (integrable6 (meas i) (yn i)) ?_
    intro w
    have : Nonempty (walks false n k) := (walks_nonempty ..).to_subtype
    exact Real.exp_le_exp.mpr (mul_le_mul_of_nonpos_left
      (le_ciInf fun ds ↦ path ds.val ds.property w) (neg_nonpos.mpr rate_pos.le))
  refine (mul_le_mul_of_nonneg_left cover (origin_pos u g hg).le).trans ?_
  have step := race_eq EdenAxis.law r (fun j ↦ ∃ a, (n:ℤ) ≤ h j a) Y
    effective rate_pos nonneg race
  simpa only [hstart] using discounted6 u g hg r h n T nonneg loc proj Ttop step i

def AllProfiles (g : Tables) := ∀ d : ℕ, ∀ h, Charged (1 : ZMod (d+13)) g h

theorem laplace6 (g : Tables) (hg : Bounds g) (profiles : AllProfiles g) (n : ℕ) :
    (∫ w, Real.exp (-effective * line n w) ∂EdenAxis.law) ≤ (59/100:ℝ)^n := by
  have hx : Tendsto (fun k ↦ ∫ w, Real.exp (-effective * shortTime false n k w) ∂EdenAxis.law)
      atTop (𝓝 (∫ w, Real.exp (-effective * line n w) ∂EdenAxis.law)) := by
    apply tendsto_integral_of_dominated_convergence (fun _ ↦ 1)
    · exact fun k ↦ (measurable_const.mul (short_measurable false n k)).exp.aestronglyMeasurable
    · exact integrable_const _
    · intro k
      filter_upwards with w
      rw [Real.norm_eq_abs,abs_of_pos (Real.exp_pos _),Real.exp_le_one_iff]
      exact mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr rate_pos.le) (short_nonneg ..)
    · filter_upwards with w
      exact (tendsto_const_nhds.mul (short_line_limit n w)).rexp
  exact le_of_tendsto hx (Eventually.of_forall (fun k ↦ short6 _ g hg n k
    (profiles (2*(n+k))) (EdenJoint.realization n k)))

theorem line_cutoff6 (n : ℕ)
    (laplace : (∫ w, Real.exp (-effective * line n w) ∂EdenAxis.law) ≤ (59/100:ℝ)^n) :
    EdenRational.theta * n ≤ (∫ w, point n w ∂EdenAxis.law) * effective := by
  have hi : Integrable (line n) EdenAxis.law := by
    refine (point_integrable n).mono' (line_measurable n).aestronglyMeasurable ?_
    filter_upwards with w
    rw [Real.norm_eq_abs, abs_of_nonneg (line_nonneg n w)]
    exact cover n w
  have j := convexOn_exp.map_integral_le (f := fun w ↦ -effective * line n w)
    Real.continuous_exp.continuousOn isClosed_univ
    (Eventually.of_forall (fun _ ↦ Set.mem_univ _)) (hi.const_mul _)
    (integrable6 (line_measurable n) (line_nonneg n))
  rw [integral_const_mul] at j
  have h := j.trans laplace
  have eq : (59/100:ℝ)^n = Real.exp (-(n * EdenRational.theta)) := by
    rw [EdenRational.theta, Real.exp_neg, Real.exp_nat_mul,
      Real.exp_log (by norm_num : (0:ℝ) < 100/59), ← inv_pow]
    norm_num
  rw [eq, Real.exp_le_exp] at h
  have cmp := mul_le_mul_of_nonneg_left (integral_mono hi (point_integrable n) (cover n))
    rate_pos.le
  linarith only [h, cmp]

theorem cutoff (g : Tables) (hg : Bounds g) (profiles : AllProfiles g) :
    Real.log (100/59) / effective ≤ actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) := by
  change EdenRational.theta / effective ≤ mu
  rw [show mu = CompanionFPP.directionalMeanConstant axis from
    CompanionFPP.timeSeminorm_embed axis]
  apply ge_of_tendsto (CompanionFPP.meanPassageSequence_tendsto axis)
  filter_upwards [eventually_ge_atTop (1:ℕ)] with n hn
  rw [le_div_iff₀ (show (0:ℝ) < n from Nat.cast_pos.mpr hn),div_mul_eq_mul_div,
    div_le_iff₀ rate_pos,← point_mean]
  exact line_cutoff6 n (laplace6 g hg profiles n)

end Quinn
end
#print axioms Quinn.short6
#print axioms Quinn.laplace6
#print axioms Quinn.cutoff
