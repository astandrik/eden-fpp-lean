import GammaLaw

/-! Countably many options, nonnegative tolls and no cap. We increase the
truncation level and the number of options together. The fixed first option
controls both integrals, so no interchange of two limits is needed. -/
open MeasureTheory ProbabilityTheory Filter OAI.PlanarFPP EdenAxis
open scoped Topology
noncomputable section
namespace EdenGammaPaths

local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

variable {ι : Type} (paths : ι → Finset Edge) (toll : ι → ℝ)
  (htoll : ∀ i, 0 ≤ toll i)

def approx (u : ℕ → ι) (n : ℕ) : Sample → ℝ :=
  clip (fun i : Fin (n+1) => paths (u i.val)) (fun i => toll (u i.val)) n

theorem approx_measurable (u : ℕ → ι) (n : ℕ) : Measurable (approx paths toll u n) :=
  measurable_const.min (cost_measurable (fun i : Fin (n+1) => paths (u i.val))
    (fun i => toll (u i.val)))

include htoll

theorem approx_bounds (u : ℕ → ι) (n : ℕ) (w : Sample) :
    0 ≤ approx paths toll u n w ∧ approx paths toll u n w ≤ fee (paths (u 0)) (toll (u 0)) w :=
  ⟨(clip_bounds (fun i : Fin (n+1) => paths (u i.val))
    (fun i => toll (u i.val)) (fun _ => htoll _) (Nat.cast_nonneg n) w).1,
   clip_le (fun i : Fin (n+1) => paths (u i.val)) (fun i => toll (u i.val))
    (fun _ => htoll _) w 0⟩

theorem approx_tendsto [Nonempty ι] {u : ℕ → ι} (hu : Function.Surjective u) (w : Sample) :
    Tendsto (fun n => approx paths toll u n w) atTop (𝓝 (F paths toll w)) := by
  apply tendsto_order.2
  constructor
  · intro a ha
    filter_upwards [(tendsto_natCast_atTop_atTop (R := ℝ)).eventually
      (eventually_gt_atTop a)] with n hn
    exact lt_min hn (ha.trans_le (le_ciInf fun i : Fin (n+1) =>
      cost_le paths toll htoll w (u i.val)))
  · intro a ha
    obtain ⟨i,hi⟩ := exists_lt_of_ciInf_lt (f := fun i => fee (paths i) (toll i) w) ha
    obtain ⟨m,rfl⟩ := hu i
    filter_upwards [eventually_ge_atTop m] with n hn
    exact lt_of_le_of_lt (clip_le (N := n) (fun i : Fin (n+1) => paths (u i.val))
      (fun i => toll (u i.val)) (fun _ => htoll _) w ⟨m, Nat.lt_succ_of_le hn⟩) hi

variable [Countable ι] [Nonempty ι]

/-- The log-moment bound (3) for any nonempty countable collection of alternatives. -/
theorem log_moment {t : ℝ} (ht : t < 1) :
    Real.log (∫ w, Real.exp (t * F paths toll w) ∂law) ≤
      -Real.log (1 - t) * ∫ w, F paths toll w ∂law := by
  obtain ⟨u,hu⟩ := exists_surjective_nat ι
  let g := fee (paths (u 0)) (toll (u 0))
  let Y := approx paths toll u
  have bound (n : ℕ) (w : Sample) : 0 ≤ Y n w ∧ Y n w ≤ g w :=
    approx_bounds paths toll htoll u n w
  have hm (n : ℕ) : Measurable (Y n) := approx_measurable paths toll u n
  have lim (w : Sample) : Tendsto (fun n => Y n w) atTop (𝓝 (F paths toll w)) :=
    approx_tendsto paths toll htoll hu w
  have lim1 : Tendsto (fun n => ∫ w, Y n w ∂law) atTop (𝓝 (∫ w, F paths toll w ∂law)) := by
    apply tendsto_integral_of_dominated_convergence (F := Y) g
      (fun n => (hm n).aestronglyMeasurable) (fee_integrable _ _) _ (Eventually.of_forall lim)
    exact fun n => Eventually.of_forall fun w =>
      (Real.norm_of_nonneg (bound n w).1).trans_le (bound n w).2
  have lim2 : Tendsto (fun n => ∫ w, Real.exp (t * Y n w) ∂law)
      atTop (𝓝 (∫ w, Real.exp (t * F paths toll w) ∂law)) := by
    apply tendsto_integral_of_dominated_convergence
      (F := fun n w => Real.exp (t * Y n w)) (fun w => 1 + Real.exp (t * g w))
    · exact fun n => (measurable_const.mul (hm n)).exp.aestronglyMeasurable
    · exact (integrable_const (1 : ℝ)).add (fee_exp_integrable _ _ ht)
    · exact fun n => Eventually.of_forall fun w =>
        (Real.norm_of_nonneg (Real.exp_pos _).le).trans_le
          (exp_bound (bound n w).1 (bound n w).2 t)
    · exact Eventually.of_forall fun w => (tendsto_const_nhds.mul (lim w)).rexp
  have hpos : 0 < ∫ w, Real.exp (t * F paths toll w) ∂law :=
    mgf_pos (exp_integrable paths toll htoll ht)
  apply le_of_tendsto_of_tendsto' (lim2.log hpos.ne') (tendsto_const_nhds.mul lim1)
  exact fun n => lattice_clip_moment (fun i : Fin (n+1) => paths (u i.val))
    (fun i => toll (u i.val)) (fun _ => htoll _) (Nat.cast_nonneg n) ht

omit htoll in
theorem paired_lt_one {s : ℝ} (hs : s < 1) : -(s / (1-s)) < 1 := by
  rw [neg_div', div_lt_iff₀ (sub_pos.mpr hs)]
  linarith

/-- The positive and negative tilts cancel even for nonzero deterministic tolls. -/
theorem moment_pair {s : ℝ} (hs : s < 1) :
    (∫ w, Real.exp (s * F paths toll w) ∂law) *
      (∫ w, Real.exp (-(s / (1-s)) * F paths toll w) ∂law) ≤ 1 := by
  have ht := paired_lt_one hs
  apply EdenGamma.gamma_pair _ _ s (∫ w, F paths toll w ∂law)
    (mgf_pos (exp_integrable paths toll htoll hs))
    (mgf_pos (exp_integrable paths toll htoll ht)) hs
  · rw [neg_mul, mul_comm]
    simpa only [mgf, neg_mul] using log_moment paths toll htoll hs
  · rw [neg_mul, mul_comm]
    simpa only [mgf, sub_neg_eq_add, neg_mul] using log_moment paths toll htoll ht

end EdenGammaPaths
