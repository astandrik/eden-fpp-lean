import Internal
import Markov

open Filter Topology EdenInternal EdenCesaro
noncomputable section
namespace EdenFinal
variable {σ S : Type} [Fintype σ] [Fintype S] (N : Network σ S)
  (start : S → σ) (V : S → ℝ) (W : σ → ℝ)

/-- The graph is an explicit hypothesis. Local constraints are the
ones checked on every word + mask, including all ordinary fills. -/
theorem policy_limit
    (rows : ∀ i, N.base (10^9) V i + (∑ j, N.r i j * W j) ≤ N.d i * W i ∧
      N.d i * W i ≤ N.base (10^9) V i + (∑ j, N.r i j * W j) + N.a i*33)
    (extrema : ∀ s, 434953262 ≤ W (start s) - V s ∧ W (start s) - V s ≤ 434953314) :
    ∃ x : S → ℝ, transition (N.P start) x = x ∧ ∀ s,
      Tendsto (fun n : ℕ => total (transition (N.P start)) (N.g start 1) s n / n)
        atTop (𝓝 (x s)) ∧
      434953229/10^9 ≤ x s ∧ x s ≤ 434953314/10^9 :=
  stochastic_mean (N.P start) (N.P_nonneg start) (N.P_rowsum start)
    (N.g start 1) (fun s => V s / 10^9) _ _ (N.bounds13_normalized start V W rows extrema)

/-- Reducibility need not disappear. Two absorbing classes show that
the existence of the limit does not give a common value for all starts. -/
theorem different_limits :
    ∃ g : Bool → ℝ, ∀ b,
      Tendsto (fun n : ℕ => total 1 g b n / n) atTop (𝓝 (if b then 1 else 0)) := by
  let g : Bool → ℝ := fun b => if b then 1 else 0
  exact ⟨g, fun b => tendsto_decomp 1 (by simp) g g 0 (by simp) (by simp) b⟩

end EdenFinal
end

#check EdenFinal.policy_limit
#print axioms EdenFinal.policy_limit
#print axioms EdenFinal.different_limits
