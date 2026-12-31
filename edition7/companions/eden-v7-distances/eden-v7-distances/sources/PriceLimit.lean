import Markov
import IntegerTransfer
open Filter Topology EdenCesaro EdenInternal
noncomputable section
namespace EdenFinal
variable {σ S : Type} [Fintype σ] [Fintype S] (T : Counts σ S)
  (start : S → σ) (V : S → ℤ) (W : σ → ℤ)

/-- Existence and bounds need the verified signed prices, not a
stationary distribution. The limit may still depend on the seed. -/
theorem integer_policy_mean
    (sl : ∀ i, 0 ≤ T.slack V W i ∧ T.slack V W i ≤ T.advance i * 33)
    (bounds : ∀ s, 434953262 ≤ W (start s) - V s ∧ W (start s) - V s ≤ 434953314) :
    ∃ x : S → ℝ, transition (T.network.P start) x = x ∧ ∀ s,
      Tendsto (fun n : ℕ => total (transition (T.network.P start)) (T.network.g start 1) s n / n)
        atTop (𝓝 (x s)) ∧
      434953229/10^9 ≤ x s ∧ x s ≤ 434953314/10^9 :=
  stochastic_mean (T.network.P start) (T.network.P_nonneg start) (T.network.P_rowsum start)
    (T.network.g start 1) (fun i => (V i : ℝ) / 10^9) _ _
    (T.integer_bounds13 start V W sl bounds)
end EdenFinal
end

open EdenFinal
#check integer_policy_mean
#print axioms EdenFinal.integer_policy_mean

example {σ S : Type} [Fintype σ] [Fintype S] (T : Counts σ S)
    (start : S → σ) (V : S → ℤ) (W : σ → ℤ)
    (sl : ∀ i, 0 ≤ T.degree i * W i -
      ((10^9 + ∑ t, T.q i t * V t) + ∑ j, T.r i j * W j) ∧
      T.degree i * W i - ((10^9 + ∑ t, T.q i t * V t) + ∑ j, T.r i j * W j)
       ≤ (∑ t, T.q i t)*33)
    (bounds : ∀ s, 434953262 ≤ W (start s) - V s ∧ W (start s) - V s ≤ 434953314) :
    ∃ x : S → ℝ, transition (T.network.P start) x = x ∧ ∀ s,
      Tendsto (fun n : ℕ => total (transition (T.network.P start)) (T.network.g start 1) s n / n)
        atTop (𝓝 (x s)) ∧
      434953229/1000000000 ≤ x s ∧ x s ≤ 434953314/1000000000 := by
  simpa only [show (10:ℝ)^9=1000000000 by norm_num] using
    integer_policy_mean T start V W sl bounds
