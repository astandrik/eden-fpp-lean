import RimTime7

/-! Read back the strengthened theorem with the frontiers defined by walks,
and both cutoffs defined as suprema of sets of indices. -/
noncomputable section
namespace V7TimeRead
open MeasureTheory Filter IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 55000

def axial (w : IndependentAxis.Field) (t : ℝ) : Set ℕ :=
  {n | ∃ p : graph.Walk (0, 0) ((n : ℤ), 0), cost w p ≤ t}

def anyHeight (w : IndependentAxis.Field) (t : ℝ) : Set ℕ :=
  {n | ∃ j : ℤ, ∃ p : graph.Walk (0, 0) ((n : ℤ), j), cost w p ≤ t}

def endpoint (h : ℕ → ℝ) (t : ℝ) : ℕ :=
  sSup {n : ℕ | (if n = 0 then 0 else h n) ≤ t}

def claim (m u v₀ v₁ : ℝ)
    (L T : ℕ → IndependentAxis.Field → ℝ)
    (X Y : IndependentAxis.Field → ℝ → Set ℕ)
    (confidence : ℝ → ℝ) : Prop :=
  ∃! c : ℝ, m ≤ c ∧ c ≤ u ∧ v₀ ≤ 1/c ∧ 1/c ≤ v₁ ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ L n w/n) atTop (𝓝 c) ∧
      Tendsto (fun n : ℕ ↦ T n w/n) atTop (𝓝 c) ∧
      Tendsto (fun t : ℝ ↦ (sSup (X w t) : ℕ) / t) atTop (𝓝 (1/c)) ∧
      Tendsto (fun t : ℝ ↦ (sSup (Y w t) : ℕ) / t) atTop (𝓝 (1/c))) ∧
    (∀ n : ℕ, Integrable (fun w ↦ L n w / n) law) ∧
    (∀ n : ℕ, Integrable (fun w ↦ T n w / n) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |L n w/n-c| ∂law) atTop (𝓝 0) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |T n w/n-c| ∂law) atTop (𝓝 0) ∧
    ∀ δ : ℝ, 0 < δ → δ ≤ 1 →
      let A := V7Formula.A m δ
      let B := V7Formula.B u δ
      Tendsto (fun n : ℕ ↦ A n/n) atTop (𝓝 c) ∧
      Tendsto (fun n : ℕ ↦ B n/n) atTop (𝓝 c) ∧
      Tendsto (fun t : ℝ ↦ (endpoint B t : ℝ)/t) atTop (𝓝 (1/c)) ∧
      Tendsto (fun t : ℝ ↦ (endpoint A t : ℝ)/t) atTop (𝓝 (1/c)) ∧
      ∃ E : Set IndependentAxis.Field, MeasurableSet E ∧ confidence δ ≤ law.real E ∧
        ∀ w ∈ E, (∀ n : ℕ, 0<n → A n ≤ L n w ∧ L n w ≤ T n w ∧ T n w ≤ B n) ∧
          ∀ t : ℝ, 0 ≤ t → endpoint B t ≤ sSup (X w t) ∧ sSup (X w t) ≤ sSup (Y w t) ∧
            sSup (Y w t) ≤ endpoint A t ∧
            ∀ n : ℕ, (n ∈ X w t ↔ T n w ≤ t) ∧ (n ∈ Y w t ↔ L n w ≤ t) ∧
              (n ≤ sSup (Y w t) ↔ L n w ≤ t)

theorem exact_reading : claim (40169171120966/10^14) (10^17/244709083731903178)
    (244709083731903178/10^17) (10^14/40169171120966) line passage
    axial anyHeight (fun δ ↦ 1-δ) :=
  V7Front.revised

end V7TimeRead
#check V7TimeRead.exact_reading
#print axioms V7TimeRead.exact_reading

