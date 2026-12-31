import Cesaro
open Filter Topology
noncomputable section
namespace EdenCesaro

variable {σ : Type*} [Fintype σ]

def transition (p : σ → σ → ℝ) : Module.End ℝ (σ → ℝ) where
  toFun f i := ∑ j, p i j * f j
  map_add' f g := by
    funext i
    simp [mul_add, Finset.sum_add_distrib]
  map_smul' c f := by
    funext i
    simp [Finset.mul_sum, mul_left_comm]

theorem transition_apply (p : σ → σ → ℝ) (f : σ → ℝ) (i : σ) :
    transition p f i = ∑ j, p i j * f j := rfl

theorem monotone_transition (p : σ → σ → ℝ) (hp : ∀ i j, 0 ≤ p i j) :
    Monotone (transition p) := by
  intro f g h i
  exact Finset.sum_le_sum (fun j _ => mul_le_mul_of_nonneg_left (h j) (hp i j))

theorem fixes_constants (p : σ → σ → ℝ) (hs : ∀ i, ∑ j, p i j = 1) (c : ℝ) :
    transition p (fun _ => c) = (fun _ => c) := by
  ext i
  rw [transition_apply, ← Finset.sum_mul, hs, one_mul]

theorem nonexpansive (p : σ → σ → ℝ) (hp : ∀ i j, 0 ≤ p i j)
    (hs : ∀ i, ∑ j, p i j = 1) (f : σ → ℝ) : ‖transition p f‖ ≤ ‖f‖ := by
  apply (pi_norm_le_iff_of_nonneg (norm_nonneg f)).mpr
  intro i
  rw [transition_apply]
  apply le_trans (norm_sum_le _ _)
  calc
    _ ≤ ∑ j, p i j * ‖f‖ := by
      apply Finset.sum_le_sum
      intro j _
      rw [norm_mul, Real.norm_eq_abs, abs_of_nonneg (hp i j)]
      exact mul_le_mul_of_nonneg_left (norm_le_pi_norm f j) (hp i j)
    _ = ‖f‖ := by rw [← Finset.sum_mul, hs, one_mul]

/-- Partial sums of a fixed reward for a finite row-stochastic matrix.
No irreducibility, stationarity or initialization in equilibrium. -/
theorem stochastic_mean (p : σ → σ → ℝ) (hp : ∀ i j, 0 ≤ p i j)
    (hs : ∀ i, ∑ j, p i j = 1) (g v : σ → ℝ) (lo hi : ℝ)
    (limits : ∀ i, lo ≤ g i + (∑ j, p i j * v j) - v i ∧
                         g i + (∑ j, p i j * v j) - v i ≤ hi) :
    ∃ x : σ → ℝ, transition p x = x ∧ ∀ s,
      Tendsto (fun n : ℕ => total (transition p) g s n / n) atTop (𝓝 (x s)) ∧
      lo ≤ x s ∧ x s ≤ hi := by
  let P := transition p
  have hc : ∀ f, ‖P f‖ ≤ ‖f‖ := nonexpansive p hp hs
  obtain ⟨x, fixed, conv⟩ := finite_cesaro P hc g
  refine ⟨x, fixed, fun s => ⟨conv s, ?_⟩⟩
  let h := fun n : ℕ => ((P^n) v) s
  apply EdenPolicy.limit_between (total P g s) h lo hi (‖v‖ + ‖v‖) (x s)
  · simp [total]
  · intro j
    have mono : Monotone (P ^ j) := by
      induction j with
      | zero => intro a b hab; simpa using hab
      | succ k ih =>
        intro a b hab
        rw [pow_succ', Module.End.mul_apply, Module.End.mul_apply]
        exact monotone_transition p hp (ih hab)
    have pc (c : ℝ) : (P ^ j) (fun _ => c) = fun _ => c := by
      clear mono
      induction j with
      | zero => simp
      | succ k ih =>
        rw [pow_succ, Module.End.mul_apply, show P (fun _ => c) = _ from fixes_constants p hs c]
        exact ih
    have h₁ : (fun _ => lo) ≤ g + P v - v := fun i => (limits i).1
    have h₂ : g + P v - v ≤ (fun _ => hi) := fun i => (limits i).2
    have h₃ := mono h₁ s
    have h₄ := mono h₂ s
    rw [pc, map_sub, map_add, Pi.sub_apply, Pi.add_apply] at h₃ h₄
    dsimp [h]
    rw [total_succ, pow_succ, Module.End.mul_apply]
    constructor <;> linarith only [h₃,h₄]
  · intro n
    simpa [h] using bias_bound P hc v s n
  · exact conv s

end EdenCesaro
#print axioms EdenCesaro.total_succ
#print axioms EdenCesaro.total_decomp
#print axioms EdenCesaro.bias_bound
#print axioms EdenCesaro.tendsto_decomp
#print axioms EdenCesaro.finite_cesaro
#print axioms EdenCesaro.transition_apply
#print axioms EdenCesaro.monotone_transition
#print axioms EdenCesaro.fixes_constants
#print axioms EdenCesaro.nonexpansive
#print axioms EdenCesaro.stochastic_mean
