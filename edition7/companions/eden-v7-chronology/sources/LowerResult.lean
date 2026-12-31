import AnchorBridge

/-! Reduction to (i) local, unscaled table checks and (ii) a finite
probabilistic realization. No assumptions refer to the early event's
probability, its Laplace bound, a generator inequality or the value of μ. -/
noncomputable section
namespace EdenLower
open MeasureTheory Set EdenAxis OAI.PlanarFPP
local instance : IsProbabilityMeasure EdenAxis.law :=
  exponentialProductLaw_environment.probability

/-- Each starting profile can use its own finite joint state space. In
the intended application Y records the remaining *box* hitting time given
its discovered set, using fresh edge weights. Stopping the comparison
when heights hit n does not require that the box has hit n by then. -/
def Realization {ι : Type} [AddCommGroup ι] [Fintype ι]
    (u : ι) (n k : ℕ) (H : Starts ι) : Prop :=
  ∃ (m : ℕ) (i : Fin m) (r : Fin m → Fin m → ℝ)
    (h : Fin m → Profile ι) (Y : Fin m → Sample → ℝ),
    h i = H.val ∧
    (∀ a b, 0 ≤ r a b) ∧
    (∀ j, Measurable (Y j)) ∧ (∀ j w, 0 ≤ Y j w) ∧
    (∀ ds ∈ walks false n k, ∀ w, Y i w ≤ pathCost (weights w) 0 ds) ∧
    RaceLaw EdenAxis.law r (fun j => ∃ a, (n:ℤ) ≤ h j a) Y ∧
    (∀ j, ¬(∃ a, (n:ℤ) ≤ h j a) → ∀ f : Profile ι → ℝ,
      generator r (fun y => f (h y)) j = wall u (h j) f)

theorem discount_integrable {Y : Sample → ℝ} (hm : Measurable Y)
    (hn : ∀ w, 0 ≤ Y w) :
    Integrable (fun w => Real.exp (-EdenRational.rate * Y w)) EdenAxis.law := by
  refine Integrable.of_bound ((measurable_const.mul hm).exp.aestronglyMeasurable) 1 ?_
  filter_upwards with w
  rw [Real.norm_eq_abs,abs_of_pos (Real.exp_pos _),Real.exp_le_one_iff]
  exact mul_nonpos_of_nonpos_of_nonneg (by norm_num [EdenRational.rate]) (hn w)

theorem short_early {ι : Type} [AddCommGroup ι] [Fintype ι] (u : ι)
    (g : Tables) (hg : Floors g) (n k : ℕ)
    (loc : ∀ h, Local u g h EdenRational.rate)
    (box : ∀ H, Realization u n k H) :
    (∫ w, Real.exp (-EdenRational.rate * shortTime false n k w) ∂EdenAxis.law) ≤
      (59/100:ℝ)^n := by
  apply cancel_anchor u g hg n
  intro H
  obtain ⟨m,i,r,h,Y,hstart,nonneg,meas,yn,path,race,proj⟩ := box H
  have hc : 0 < EdenRational.rate := by norm_num [EdenRational.rate]
  let T (s : Fin m) := ∫ w, Real.exp (-EdenRational.rate * Y s w) ∂EdenAxis.law
  have Ttop (j : Fin m) : T j ≤ 1 := by
    have le : T j ≤ ∫ _ : Sample, (1:ℝ) ∂EdenAxis.law := by
      exact integral_mono (discount_integrable (meas j) (yn j)) (integrable_const _)
        (fun w => Real.exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg
          (neg_nonpos.mpr hc.le) (yn j w)))
    simpa using le
  have cover : (∫ w, Real.exp (-EdenRational.rate * shortTime false n k w) ∂EdenAxis.law)
      ≤ T i := by
    refine integral_mono (discount_integrable (short_measurable false n k)
      (short_nonneg false n k)) (discount_integrable (meas i) (yn i)) ?_
    intro w
    have : Nonempty (walks false n k) := (walks_nonempty ..).to_subtype
    exact Real.exp_le_exp.mpr (mul_le_mul_of_nonpos_left
      (le_ciInf fun ds => path ds.val ds.property w) (neg_nonpos.mpr hc.le))
  refine (mul_le_mul_of_nonneg_left cover (anchor_pos u g hg).le).trans ?_
  have step := race_eq EdenAxis.law r (fun j => ∃ a, (n:ℤ) ≤ h j a) Y
    EdenRational.rate hc nonneg race
  simpa only [hstart] using discounted u g hg r h EdenRational.rate n T
    hc nonneg loc proj Ttop step i

/-- The same tables may be tested on cycles of different lengths. The
dimension is chosen before taking the infimum over starting profiles. -/
def LowerInput (g : Tables) : Prop :=
  Floors g ∧ ∀ n k : ℕ, ∃ d : ℕ,
    (∀ h, Local (1 : ZMod (d+13)) g h EdenRational.rate) ∧
    (∀ H, Realization (1 : ZMod (d+13)) n k H)

theorem lower_estimate (g : Tables) (h : LowerInput g) (n k : ℕ) :
    (∫ w, Real.exp (-EdenRational.rate * shortTime false n k w) ∂EdenAxis.law) ≤
      (59/100:ℝ)^n := by
  obtain ⟨d,localChecks,jointLaw⟩ := h.2 n k
  exact short_early (1 : ZMod (d+13)) g h.1 n k localChecks jointLaw

theorem lower_axis (g : Tables) (h : LowerInput g) :
    (3843339737:ℝ)/10000000000 ≤ mu :=
  EdenAxis.from_early (early_of_laplace (laplace_of_short (lower_estimate g h)))

theorem strict_lower (g : Tables) (h : LowerInput g) :
    (1153:ℝ)/3000 < mu := EdenRational.simple_lower mu (lower_axis g h)

theorem strict_interval (g : Tables) (h : LowerInput g)
    (overhead : ℝ)
    (late : ∀ n : ℕ, ∃ B : ℝ, ∀ j : ℕ, 0 < j → ∃ k : ℕ,
      (∫ w, shortTime true (j^2*(n+4)) k w ∂EdenAxis.law) ≤
        (j:ℝ)^2*(overhead+n*(434953314/1000000000))+B*j) :
    1153/3000 < mu ∧ mu < 87/200 :=
  finite_strict_interval (lower_estimate g h) overhead late

end EdenLower
end
