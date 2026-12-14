import PeakMargin

/-! Same finite comparison and exhaustion as in Quinn.QStopping.
Here the exit cost is a linear combination of consecutive window masses. -/
noncomputable section
namespace EdenPeak
open Quinn EdenAxis EdenLower OAI OAI.PlanarFPP MeasureTheory Filter
open scoped Topology
local instance : IsProbabilityMeasure EdenAxis.law :=
  exponentialProductLaw_environment.probability
set_option maxHeartbeats 1500000

variable {ι : Type} [AddCommGroup ι] [Fintype ι] (u : ι)

def Charged42 (g : Tables) (h : Profile ι) : Prop :=
  ∃ F U : ℕ → ι → ℝ, (∀ a, U 0 a = 0) ∧
    (∀ k < 6, ∀ a,
      (charge u g h test k a + charge u g h test k (a+u) + F k a - F k (a+u)) +
      U k a/2 + U k (a+u)/2 ≤ U (k+1) a) ∧
    (∀ a, U 6 a ≤ allowance u h a)

variable {S : Type} [Fintype S]

theorem drift42 (g : Tables) (hg : Bounds g) (r : S → S → ℝ)
    (h : S → Profile ι) (i : S)
    (proj : ∀ f : Profile ι → ℝ,
      generator r (fun j ↦ f (h j)) i = wall u (h i) f)
    (loc : Charged42 u g (h i)) :
    generator r (fun j ↦ V u g (h j)) i ≤ newRate * V u g (h i) := by
  obtain ⟨F,U,h0,localStep,h6⟩ := loc
  let J := charge u g (h i) test
  let D := fun k a ↦ J k a + J k (a+u) + F k a - F k (a+u)
  have summable (k : ℕ) : ∑ a, D k a = 2 * ∑ a, J k a := by
    have jrot : (∑ a, J k (a+u)) = ∑ a, J k a := Equiv.sum_comp (Equiv.addRight u) _
    have frot : (∑ a, F k (a+u)) = ∑ a, F k a := Equiv.sum_comp (Equiv.addRight u) _
    unfold D
    rw [Finset.sum_sub_distrib,Finset.sum_add_distrib,Finset.sum_add_distrib,jrot,frot]
    ring
  have identified (k : ℕ) (a : ι) :
      J k a = generator r (fun j ↦ contribution u g (h j) k a) i -
        test * contribution u g (h i) k a := by
    rw [proj (fun H ↦ contribution u g H k a)]
    rfl
  have total : (∑ k ∈ Finset.range 6, ∑ a, D k a) =
      2 * (generator r (fun j ↦ V u g (h j)) i - test * V u g (h i)) := by
    simp_rw [summable,← Finset.mul_sum]
    apply congrArg (fun x : ℝ ↦ 2 * x)
    unfold V
    rw [generator_sum r i (Finset.range 6)
      (fun k j ↦ ∑ a, contribution u g (h j) k a),Finset.mul_sum,← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro k _
    rw [generator_sum r i Finset.univ
      (fun a j ↦ contribution u g (h j) k a),Finset.mul_sum,← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun a _ ↦ identified k a
  apply reserve u g hg (h i)
  rw [← total]
  exact (EdenLong.budget (Equiv.addRight u) D U h0 6 localStep).trans
    (Finset.sum_le_sum fun a _ ↦ h6 a)


theorem discounted42 (g : Tables) (hg : Bounds g)
    (r : S → S → ℝ) (h : S → Profile ι) (n : ℕ)
    (T : S → ℝ) (nonneg : ∀ i j, 0 ≤ r i j)
    (loc : ∀ H, Charged42 u g H)
    (proj : ∀ i, ¬(∃ a, (n:ℤ) ≤ h i a) → ∀ f : Profile ι → ℝ,
      generator r (fun j ↦ f (h j)) i = wall u (h i) f)
    (upper : ∀ i, T i ≤ 1)
    (step : ∀ i, ¬(∃ a, (n:ℤ) ≤ h i a) → generator r T i = newRate*T i)
    (i : S) :
    origin u g * T i ≤ q^n * V u g (h i) := by
  refine comparison r newRate (fun j ↦ ∃ a, (n:ℤ) ≤ h j a)
    (fun j ↦ origin u g * T j) (fun j ↦ q^n * V u g (h j))
    newRate_pos nonneg ?_ ?_ ?_ i
  · intro j hit
    exact (mul_le_of_le_one_right (origin_pos u g hg).le (upper j)).trans
      (origin_hit u g hg n (h j) hit)
  · intro j hj
    rw [generator_mul,step j hj]
    exact le_of_eq (by ring)
  · intro j hj
    rw [generator_mul r (q^n) (fun y ↦ V u g (h y))]
    have hq : 0 ≤ q^n := pow_nonneg (by norm_num [q]) _
    have bound := drift42 u g hg r h j (proj j hj) (loc (h j))
    exact (mul_le_mul_of_nonneg_left bound hq).trans (le_of_eq (by ring))

theorem integrable42 {Y : Sample → ℝ} (hm : Measurable Y) (hn : ∀ w, 0 ≤ Y w) :
    Integrable (fun w ↦ Real.exp (-newRate * Y w)) EdenAxis.law := by
  refine Integrable.of_bound ((measurable_const.mul hm).exp.aestronglyMeasurable) 1 ?_
  filter_upwards with w
  rw [Real.norm_eq_abs,abs_of_pos (Real.exp_pos _),Real.exp_le_one_iff]
  exact mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr newRate_pos.le) (hn w)

theorem short42 (g : Tables) (hg : Bounds g) (n k : ℕ)
    (loc : ∀ h, Charged42 u g h) (box : ∀ H, Realization u n k H) :
    (∫ w, Real.exp (-newRate * shortTime false n k w) ∂EdenAxis.law) ≤ (59/100:ℝ)^n := by
  apply cancel_origin u g hg n
  intro H
  obtain ⟨m,i,r,h,Y,hstart,nonneg,meas,yn,path,race,proj⟩ := box H
  let T (s : Fin m) := ∫ w, Real.exp (-newRate * Y s w) ∂EdenAxis.law
  have Ttop (j : Fin m) : T j ≤ 1 := by
    have le : T j ≤ ∫ _ : Sample, (1:ℝ) ∂EdenAxis.law := by
      exact integral_mono (integrable42 (meas j) (yn j)) (integrable_const _)
        (fun w ↦ Real.exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg
          (neg_nonpos.mpr newRate_pos.le) (yn j w)))
    simpa using le
  have cover : (∫ w, Real.exp (-newRate * shortTime false n k w) ∂EdenAxis.law)
      ≤ T i := by
    refine integral_mono (integrable42 (short_measurable false n k)
      (short_nonneg false n k)) (integrable42 (meas i) (yn i)) ?_
    intro w
    have : Nonempty (walks false n k) := (walks_nonempty ..).to_subtype
    exact Real.exp_le_exp.mpr (mul_le_mul_of_nonpos_left
      (le_ciInf fun ds ↦ path ds.val ds.property w) (neg_nonpos.mpr newRate_pos.le))
  refine (mul_le_mul_of_nonneg_left cover (origin_pos u g hg).le).trans ?_
  have step := race_eq EdenAxis.law r (fun j ↦ ∃ a, (n:ℤ) ≤ h j a) Y
    newRate newRate_pos nonneg race
  simpa only [hstart] using discounted42 u g hg r h n T nonneg loc proj Ttop step i

def AllProfiles42 (g : Tables) := ∀ d : ℕ, ∀ h, Charged42 (1 : ZMod (d+13)) g h

theorem laplace42 (g : Tables) (hg : Bounds g) (profiles : AllProfiles42 g) (n : ℕ) :
    (∫ w, Real.exp (-newRate * line n w) ∂EdenAxis.law) ≤ (59/100:ℝ)^n := by
  have hx : Tendsto (fun k ↦ ∫ w, Real.exp (-newRate * shortTime false n k w) ∂EdenAxis.law)
      atTop (𝓝 (∫ w, Real.exp (-newRate * line n w) ∂EdenAxis.law)) := by
    apply tendsto_integral_of_dominated_convergence (fun _ ↦ 1)
    · exact fun k ↦ (measurable_const.mul (short_measurable false n k)).exp.aestronglyMeasurable
    · exact integrable_const _
    · intro k
      filter_upwards with w
      rw [Real.norm_eq_abs,abs_of_pos (Real.exp_pos _),Real.exp_le_one_iff]
      exact mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr newRate_pos.le) (short_nonneg ..)
    · filter_upwards with w
      exact (tendsto_const_nhds.mul (short_line_limit n w)).rexp
  exact le_of_tendsto hx (Eventually.of_forall (fun k ↦ short42 _ g hg n k
    (profiles (2*(n+k))) (EdenJoint.realization n k)))

theorem line_cutoff42 (n : ℕ)
    (laplace : (∫ w, Real.exp (-newRate * line n w) ∂EdenAxis.law) ≤ (59/100:ℝ)^n) :
    EdenRational.theta * n ≤ (∫ w, point n w ∂EdenAxis.law) * newRate := by
  have hi : Integrable (line n) EdenAxis.law := by
    refine (point_integrable n).mono' (line_measurable n).aestronglyMeasurable ?_
    filter_upwards with w
    rw [Real.norm_eq_abs, abs_of_nonneg (line_nonneg n w)]
    exact cover n w
  have j := convexOn_exp.map_integral_le (f := fun w ↦ -newRate * line n w)
    Real.continuous_exp.continuousOn isClosed_univ
    (Eventually.of_forall (fun _ ↦ Set.mem_univ _)) (hi.const_mul _)
    (integrable42 (line_measurable n) (line_nonneg n))
  rw [integral_const_mul] at j
  have h := j.trans laplace
  have eq : (59/100:ℝ)^n = Real.exp (-(n * EdenRational.theta)) := by
    rw [EdenRational.theta, Real.exp_neg, Real.exp_nat_mul,
      Real.exp_log (by norm_num : (0:ℝ) < 100/59), ← inv_pow]
    norm_num
  rw [eq, Real.exp_le_exp] at h
  have cmp := mul_le_mul_of_nonneg_left (integral_mono hi (point_integrable n) (cover n))
    newRate_pos.le
  linarith only [h, cmp]

theorem cutoff42 (g : Tables) (hg : Bounds g) (profiles : AllProfiles42 g) :
    Real.log (100/59) / newRate ≤ actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) := by
  change EdenRational.theta / newRate ≤ mu
  rw [show mu = CompanionFPP.directionalMeanConstant axis from
    CompanionFPP.timeSeminorm_embed axis]
  apply ge_of_tendsto (CompanionFPP.meanPassageSequence_tendsto axis)
  filter_upwards [eventually_ge_atTop (1:ℕ)] with n hn
  rw [le_div_iff₀ (show (0:ℝ) < n from Nat.cast_pos.mpr hn),div_mul_eq_mul_div,
    div_le_iff₀ newRate_pos,← point_mean]
  exact line_cutoff42 n (laplace42 g hg profiles n)


end EdenPeak
end
#print axioms EdenPeak.drift42
#print axioms EdenPeak.laplace42
#print axioms EdenPeak.cutoff42
