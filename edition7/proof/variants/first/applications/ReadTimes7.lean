import RealTime7

/-! Literal check of the twelve rows against the actual supremum of the
coordinates reached by walks. A single measurable event witnesses all rows. -/
noncomputable section
namespace V7Read
open MeasureTheory IndependentAxis
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 35000

def D (w : IndependentAxis.Field) (t : ℝ) : ℕ :=
  sSup {k : ℕ | ∃ p : graph.Walk (0,0) ((k:ℤ),0), cost w p ≤ t}

def R (w : IndependentAxis.Field) (t : ℝ) : ℕ :=
  sSup {k : ℕ | ∃ j : ℤ, ∃ p : graph.Walk (0,0) ((k:ℤ),j), cost w p ≤ t}

def timeRow (n : ℕ) (a b : ℝ) (w : IndependentAxis.Field) : Prop :=
  a ≤ line n w ∧ line n w ≤ passage n w ∧ passage n w ≤ b

def spaceRow (t : ℝ) (a b : ℕ) (w : IndependentAxis.Field) : Prop :=
  a ≤ D w t ∧ D w t ≤ R w t ∧ R w t ≤ b

def rows (w : IndependentAxis.Field) : Prop :=
  timeRow 1000 242 733 w ∧
  timeRow 10000 3440 5085 w ∧
  timeRow 100000 38190 44133 w ∧
  timeRow 1000000 395000 419544 w ∧
  timeRow 10000000 3994484 4122894 w ∧
  timeRow 100000000 40094422 40986168 w ∧
  spaceRow 1000 1490 3267 w ∧
  spaceRow 10000 20912 27362 w ∧
  spaceRow 100000 232294 257075 w ∧
  spaceRow 1000000 2404860 2516544 w ∧
  spaceRow 10000000 24329038 24984901 w ∧
  spaceRow 100000000 244236126 249246645 w

theorem twelve :
    ∃ E : Set IndependentAxis.Field, MeasurableSet E ∧
      (99999:ℝ)/100000 ≤ law.real E ∧ ∀ w ∈ E, rows w := by
  obtain ⟨E,he,hp,h⟩ := V7Front.combined
  exact ⟨E,he,le_trans (by norm_num) hp,fun w hw ↦ (h w hw).2.1⟩

end V7Read
#check V7Read.twelve
#print axioms V7Read.twelve
