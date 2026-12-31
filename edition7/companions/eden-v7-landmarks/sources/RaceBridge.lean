import RaceStep
/-! The finite race law on the actual random field follows from deterministic
identities of the residual cost. A common finite set can include dummy clocks. -/
open MeasureTheory ProbabilityTheory Set Real Filter
open AhlbergHoffman.Strict.Improvement.EntropyTensorization
open OAI.PlanarFPP EdenLower
open EdenTensor
noncomputable section
namespace EdenRace
variable {E : Type} [Fintype E] [DecidableEq E]

variable {S : Type} [Fintype S] [DecidableEq S]

/-- Multiple arrows to the same successor add their intensities. -/
def rates (A : S → Finset E) (next : S → E → S) (s j : S) : ℝ :=
  ∑ e ∈ A s, if next s e = j then (1:ℝ) else 0

omit [Fintype E] [DecidableEq E] [Fintype S] in
lemma rates_nonneg (A : S → Finset E) (next : S → E → S) (s j : S) :
    0 ≤ rates A next s j :=
  Finset.sum_nonneg fun _ _ ↦ by split <;> norm_num

omit [Fintype E] [DecidableEq E] in
lemma by_arrow (A : S → Finset E) (next : S → E → S) (s : S) (F : S → ℝ) :
    (∑ j, rates A next s j * F j) = ∑ e ∈ A s, F (next s e) := by
  simp only [rates,Finset.sum_mul,ite_mul,one_mul,zero_mul]
  rw [Finset.sum_comm]
  simp

omit [Fintype E] [DecidableEq E] in
lemma rates_degree (A : S → Finset E) (next : S → E → S) (s : S) :
    degree (rates A next) s = ((A s).card:ℝ) := by
  simpa [degree] using by_arrow A next s (fun _ ↦ 1)

omit [Fintype E] [DecidableEq E] in
lemma rates_generator (A : S → Finset E) (next : S → E → S) (s : S) (F : S → ℝ) :
    generator (rates A next) F s = ∑ e ∈ A s, (F (next s e) - F s) :=
  by_arrow A next s (fun j ↦ F j - F s)

/-- Deterministic identity on nonnegative weights. It is enough to reason about
the price of paths when the minimum active weight t is removed. -/
def Residual (A : S → Finset E) (next : S → E → S) (hit : S → Prop)
    (Y : S → (E → ℝ) → ℝ) : Prop :=
  ∀ s, ¬hit s → ∀ i ∈ A s, ∀ t : ℝ, 0 < t → ∀ w : E → ℝ, (∀ e, 0 ≤ w e) →
    Y s (start (A s) i t w) = t + Y (next s i) w

omit [DecidableEq E] in
lemma all_positive : ∀ᵐ w ∂law E, ∀ i, 0 ≤ w i := by
  apply ae_all_iff.mpr
  intro i
  have hp := (measurePreserving_eval (fun _ : E ↦ rho) i).quasiMeasurePreserving.ae
    (show ∀ᵐ x ∂rho, 0 < x from rateOne_ae_positive)
  exact hp.mono fun _ h ↦ le_of_lt h

theorem finite_race (A : S → Finset E) (next : S → E → S) (hit : S → Prop)
    (Y : S → (E → ℝ) → ℝ) (live : ∀ s, ¬hit s → (A s).Nonempty)
    (hm : ∀ j, Measurable (Y j)) (hn : ∀ j w, 0 ≤ Y j w)
    (step : Residual A next hit Y) :
    RaceLaw (law E) (rates A next) hit Y := by
  intro s hs f hf hb
  have hg : BM (fun w ↦ f (Y s w)) :=
    BM.of_bounds (hf.measurable.comp (hm s)) (fun w ↦ hb _ (hn s w))
  rw [first_event (A s) (live s hs) hg,by_arrow,rates_degree]
  refine Finset.sum_congr rfl fun i hi ↦ ?_
  refine setIntegral_congr_fun measurableSet_Ioi ?_
  intro t ht
  apply congrArg (fun z ↦ exp (-((A s).card : ℝ)*t) * z)
  apply integral_congr_ae
  filter_upwards [all_positive] with w hw
  rw [step s hs i hi t ht w hw]

def read (index : E → Edge) (w : EdenAxis.Sample) : E → ℝ := fun e ↦ w (index e)

omit [Fintype E] [DecidableEq E] in
lemma read_meas (index : E → Edge) : Measurable (read index) :=
  measurable_pi_lambda _ fun i ↦ measurable_pi_apply (index i)

omit [DecidableEq E] in
lemma read_law {index : E → Edge} (inj : Function.Injective index) :
    EdenAxis.law.map (read index) = law E := by
  have h := exponentialProductLaw_environment.independent.precomp inj
  have m : ∀ i : E, AEMeasurable (fun w : EdenAxis.Sample ↦ w (index i)) EdenAxis.law :=
    fun i ↦ (measurable_pi_apply (index i)).aemeasurable
  rw [show EdenAxis.law.map (read index) =
      Measure.pi (fun i : E ↦ EdenAxis.law.map (fun w ↦ w (index i))) from
    h.map_fun_eq_pi_map m]
  exact congrArg Measure.pi (funext fun i ↦
    exponentialProductLaw_environment.marginal (index i))

omit [DecidableEq E] in
lemma read_integral {index : E → Edge} (inj : Function.Injective index)
    {g : (E → ℝ) → ℝ} (hg : Measurable g) :
    (∫ w, g (read index w) ∂EdenAxis.law) = ∫ w, g w ∂law E := by
  rw [← read_law inj,integral_map (read_meas index).aemeasurable hg.aestronglyMeasurable]

/-- No independence of the variables Y s across states is required. -/
theorem lattice_race {index : E → Edge} (inj : Function.Injective index)
    (A : S → Finset E) (next : S → E → S) (hit : S → Prop)
    (Y : S → (E → ℝ) → ℝ) (live : ∀ s, ¬hit s → (A s).Nonempty)
    (hm : ∀ j, Measurable (Y j)) (hn : ∀ j w, 0 ≤ Y j w)
    (step : Residual A next hit Y) :
    RaceLaw EdenAxis.law (rates A next) hit (fun j w ↦ Y j (read index w)) := by
  intro s hs f hf hb
  have he (j : S) (a : ℝ) :
      (∫ w, f (a + Y j (read index w)) ∂EdenAxis.law) =
      ∫ w, f (a + Y j w) ∂law E :=
    read_integral inj (g := fun w ↦ f (a + Y j w))
      (hf.measurable.comp (measurable_const.add (hm j)))
  have he' : (∫ w, f (Y s (read index w)) ∂EdenAxis.law) = ∫ w, f (Y s w) ∂law E :=
    read_integral inj (g := fun w ↦ f (Y s w)) (hf.measurable.comp (hm s))
  simp_rw [he',he]
  exact finite_race A next hit Y live hm hn step s hs f hf hb
end EdenRace
end
