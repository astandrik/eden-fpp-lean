import BatchProof

/-! Independent conditional arithmetic for the 4-advance argument in PR 540.
Each stage may have any number of harmless clocks. The affine-limit argument
only needs expected-value inequalities, and no independence of overlapping windows. -/
namespace Tight.Regeneration
open EdenCap
set_option maxHeartbeats 1500000

theorem stage (j h b : ℕ) (danger : b ≤ 14+2*j) :
    (1:ℝ)/(15+2*j) ≤ (1+h*(1/(15+2*j)))/(1+h+b) := by
  apply (le_div_iff₀ (by positivity)).mpr
  field_simp
  have hb : (b:ℝ) ≤ 14+2*(j:ℝ) := by exact_mod_cast danger
  linarith

theorem product : ((1:ℝ)/15)*(1/17)*(1/19)*(1/21) = 1/101745 := by norm_num

theorem gap : (434953314:ℝ)-(1367870430-932917161)=45 := by norm_num

theorem gain : (434953314 - (45:ℝ)/101745)/1000000000
    = 983429442953/2261000000000 ∧
    (434953314:ℝ)/1000000000 - 983429442953/2261000000000 = 1/2261000000000 := by
  norm_num

/-- V n denotes expected paired price. T n is expected total time of n advances.
The reflected-block overhead C is uniform. L is any lower bound for V. -/
theorem conditional (μ C L : ℝ) (T V p : ℕ → ℝ)
    (block : ∀ n : ℕ, μ * ((n:ℝ)+4) ≤ T n + C)
    (low : ∀ n, L ≤ V n)
    (nonneg : ∀ n, 0 ≤ p n)
    (returns : ∀ n : ℕ, 4 ≤ n → 1/101745 ≤ p n)
    (paired : ∀ n, 1000000000 * (T (n+1)-T n) + V (n+1) ≤ V n + 434953314 - 45*p n) :
    μ ≤ 983429442953/2261000000000 := by
  have visits (n : ℕ) : ((n:ℝ)-4)/101745 ≤ ∑ j ∈ Finset.range n, p j := by
    induction n with
    | zero => norm_num
    | succ n ih =>
      rw [Finset.sum_range_succ,Nat.cast_succ]
      by_cases hn : 4 ≤ n
      · linarith only [ih,returns n hn]
      · have lim : (n:ℝ) ≤ 3 := by exact_mod_cast (show n ≤ 3 by omega)
        have pos : 0 ≤ ∑ j ∈ Finset.range n, p j :=
          Finset.sum_nonneg (fun j _ ↦ nonneg j)
        linarith only [lim,pos,nonneg n]
  have sum (n : ℕ) : 1000000000 * (T n - T 0) + V n ≤
      V 0 + (n:ℝ)*434953314 - 45 * ∑ j ∈ Finset.range n, p j := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Finset.sum_range_succ,Nat.cast_succ]
      linarith only [ih,paired n]
  apply affine_limit _ _ (C + T 0 - 4*μ + (V 0 - L + 180/101745)/1000000000)
  intro n
  linarith only [block n,low n,sum n,visits n]

end Tight.Regeneration
#print axioms Tight.Regeneration.stage
#print axioms Tight.Regeneration.product
#print axioms Tight.Regeneration.gain
#print axioms Tight.Regeneration.conditional
