import Adaptive7

/-! One measurable event controls every choice of a positive distance.
The rates from the elementary bounds suffice, with no large certificates. -/
noncomputable section
namespace V7Choice
open IndependentAxis MeasureTheory Real
set_option autoImplicit false
set_option maxHeartbeats 3500000
set_option maxRecDepth 30000

def good (δ : ℝ) (n : ℕ) (w : IndependentAxis.Field) : Prop :=
  V7Formula.A (log 2/20) δ n ≤ line n w ∧
    line n w ≤ passage n w ∧ passage n w ≤ V7Formula.B 1 δ n

theorem simultaneous_choices {δ : ℝ} (hd : 0 < δ) :
    MeasurableSet {w | ∀ N : IndependentAxis.Field → ℕ,
       Measurable N → 0 < N w → good δ (N w) w} ∧
    1-δ ≤ law.real {w | ∀ N : IndependentAxis.Field → ℕ,
       Measurable N → 0 < N w → good δ (N w) w} := by
  have e : {w | ∀ N : IndependentAxis.Field → ℕ,
       Measurable N → 0 < N w → good δ (N w) w} =
      {w | ∀ n : ℕ, 0 < n → good δ n w} := by
    ext w
    constructor
    · intro h n hn
      exact h (fun _ ↦ n) measurable_const hn
    · intro h N _ hn
      exact h _ hn
  rw [e]
  refine ⟨?_,V7Formula.printed_event hd⟩
  have he : {w | ∀ n : ℕ, 0 < n → good δ n w} =
      ⋂ n : ℕ, {w | good δ (n+1) w} := by
    ext w
    simp only [Set.mem_ofPred_eq, Set.mem_iInter]
    constructor
    · intro h n
      exact h (n+1) (Nat.succ_pos _)
    · intro h n hn
      simpa only [Nat.sub_add_cancel hn] using h (n-1)
  rw [he]
  exact MeasurableSet.iInter fun n ↦ measurable_window _ _ _

theorem observed {δ : ℝ} (hd : 0 < δ) (N : IndependentAxis.Field → ℕ)
    (hm : Measurable N) (hp : ∀ w, 0 < N w) :
    MeasurableSet {w | good δ (N w) w} ∧
    1-δ ≤ law.real {w | good δ (N w) w} := by
  let _ : IsProbabilityMeasure law := IndependentAxis.probability
  refine ⟨V7Anytime.measurable_selected hm (V7Formula.A (log 2/20) δ) (V7Formula.B 1 δ),
    (simultaneous_choices hd).2.trans (measureReal_mono ?_)⟩
  intro w hw
  exact hw N hm (hp w)

end V7Choice
#check V7Choice.simultaneous_choices
#check V7Choice.observed
#print axioms V7Choice.simultaneous_choices
#print axioms V7Choice.observed
