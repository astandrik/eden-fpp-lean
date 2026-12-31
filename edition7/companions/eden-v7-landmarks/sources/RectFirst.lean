import RectHold

/-! Average over each distinct boundary edge. -/
open MeasureTheory ProbabilityTheory Set Filter Real OAI.PlanarFPP
open AhlbergHoffman.Strict.Improvement.EntropyTensorization
open EdenTensor EdenRace
open scoped Topology
noncomputable section
namespace EdenRect
set_option autoImplicit false
set_option maxHeartbeats 2700000
set_option maxRecDepth 8192

variable {E : Type} [Fintype E] [DecidableEq E]

theorem average_step (A : Finset E) (ha : A.Nonempty) (X : (E → ℝ) → ℝ)
    (Y : E → (E → ℝ) → ℝ) (xm : Measurable X) (xi : Integrable X (law E))
    (xn : ∀ w, 0 ≤ X w)
    (yi : ∀ e ∈ A, Integrable (Y e) (law E)) (yn : ∀ e ∈ A, ∀ w, 0 ≤ Y e w)
    (step : ∀ i ∈ A, ∀ t : ℝ, 0 < t → ∀ w : E → ℝ, (∀ e, 0 ≤ w e) →
        X (start A i t w) = t + Y i w) :
    (∫ w, X w ∂law E) = (1 + ∑ i ∈ A, ∫ w, Y i w ∂law E) / A.card := by
  have hn : 0 < (A.card:ℝ) := by exact_mod_cast Finset.card_pos.mpr ha
  let term (i : E) (n : ℕ) :=
    ∫ t in Ioi (0:ℝ), exp (-(A.card:ℝ)*t) * truncated (law E) (Y i) n t
  have hx (n : ℕ) : (∫ w, min (n:ℝ) (X w) ∂law E) = ∑ i ∈ A, term i n := by
    have b : BM (fun w => min (n:ℝ) (X w)) :=
      BM.of_bounds (measurable_const.min xm) (a := 0) (b := n) fun w =>
        ⟨le_min (Nat.cast_nonneg _) (xn w), min_le_left _ _⟩
    rw [first_event _ ha b]
    refine Finset.sum_congr rfl fun i hi => ?_
    refine setIntegral_congr_fun measurableSet_Ioi fun t ht => ?_
    apply congrArg (fun z => exp (-(A.card:ℝ)*t) * z)
    apply integral_congr_ae
    filter_upwards [all_positive] with w hw
    rw [step i hi t ht w hw]
  let value (i : E) := ((1/(A.card:ℝ)) + ∫ w, Y i w ∂law E) / A.card
  have s : Tendsto (fun n => ∑ i ∈ A, term i n) atTop (𝓝 (∑ i ∈ A, value i)) :=
    tendsto_finsetSum A (fun i hi => hold_limit (yi i hi) (yn i hi) hn)
  have e := remove_cap xi xn
  simp_rw [hx] at e
  rw [tendsto_nhds_unique e s]
  unfold value
  rw [← Finset.sum_div,Finset.sum_add_distrib,Finset.sum_const,nsmul_eq_mul]
  field_simp

omit [DecidableEq E] in
theorem price_int (p : Finset E) : Integrable (fun w => price w p) (law E) := by
  apply integrable_finsetSum
  intro e _
  have h : Integrable (fun x : ℝ => x) rho := by
    simpa [rho] using OAI.CompanionFPP.integrable_exponential_pow 1
  have m := measurePreserving_eval (fun _ : E => rho) e
  exact (integrable_const (0:ℝ)).sup ((m.integrable_comp h.aestronglyMeasurable).mpr h)

omit [DecidableEq E] in
theorem time_int {V : Type} {D : EdenRace.Graph V E} {B : Set V} (h : ∃ p, D.route B p) :
    Integrable (D.time B) (law E) := by
  obtain ⟨p,hp⟩ := h
  apply (price_int p).mono' (Graph.time_meas D B).aestronglyMeasurable
  filter_upwards with w
  rw [Real.norm_eq_abs, abs_of_nonneg (Graph.time_nonneg ⟨_,hp⟩ w)]
  exact Graph.time_le w hp

end EdenRect
#print axioms EdenRect.average_step
#print axioms EdenRect.time_int
