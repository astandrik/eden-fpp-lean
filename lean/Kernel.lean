import Mathlib

/-! The finite quadratic inequality used to join two independent slabs.
Positivity of the geometric kernel and its endpoint weights are supplied
separately. This file checks the ratio estimate including zero entries. -/
namespace EdenKernel
variable {ι : Type} [Fintype ι]

theorem exchange (K : ι → ι → ℝ) (symm : ∀ i j, K i j = K j i)
    (u v : ι → ℝ) :
    (∑ i, ∑ j, K i j * u i * v j) = ∑ i, ∑ j, K i j * v i * u j := by
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  rw [symm j i]
  ring

theorem row_eval (K : ι → ι → ℝ) (u v : ι → ℝ) :
    (∑ i, ∑ j, K i j * u i * v j) = ∑ i, u i * ∑ j, K i j * v j := by
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ring

set_option maxHeartbeats 800000 in
theorem capacity (K : ι → ι → ℝ) (symm : ∀ i j, K i j = K j i)
    (nonneg : ∀ i j, 0 ≤ K i j)
    (psd : ∀ x : ι → ℝ, 0 ≤ ∑ i, ∑ j, K i j * x i * x j)
    (p w : ι → ℝ) (hp : ∀ i, 0 ≤ p i)
    (kw : ∀ i, ∑ j, K i j * w j = 1)
    (kp : ∀ i, 0 < ∑ j, K i j * p j) :
    (∑ i, p i / (∑ j, K i j * p j)) ≤ ∑ i, w i := by
  let u := fun i => (∑ j, K i j * p j)⁻¹
  let v := fun i => p i * u i
  let r := fun i => p i * u i^2
  have sq : (∑ i, ∑ j, K i j * v i * v j) ≤ ∑ i, v i := by
    have term (i j : ι) :
        2*(K i j * v i * v j) ≤ K i j * r i * p j + K i j * p i * r j := by
      have t := mul_nonneg (mul_nonneg (mul_nonneg (nonneg i j) (hp i)) (hp j))
        (sq_nonneg (u i-u j))
      dsimp only [v,r]
      linarith only [t]
    have h := Finset.sum_le_sum (s:=Finset.univ) (fun i _ =>
      Finset.sum_le_sum (s:=Finset.univ) (fun j _ => term i j))
    simp only [← Finset.mul_sum, Finset.sum_add_distrib] at h
    have red : (∑ i, ∑ j, K i j * r i * p j) = ∑ i, v i := by
      rw [row_eval K r p]
      apply Finset.sum_congr rfl
      intro i _
      have hpos := (kp i).ne'
      dsimp only [r,v,u]
      field_simp
    rw [exchange K symm p r, red] at h
    linarith only [h]
  have row (x : ι → ℝ) : (∑ i, ∑ j, K i j * x i * w j) = ∑ i, x i := by
    rw [row_eval K x w]
    simp only [kw, mul_one]
  have z := psd (fun i => w i-v i)
  have expand (i j : ι) :
      K i j * (w i-v i) * (w j-v j) =
      K i j * w i * w j - K i j * v i * w j - K i j * w i * v j + K i j * v i * v j := by ring
  simp only [expand, Finset.sum_add_distrib, Finset.sum_sub_distrib] at z
  rw [exchange K symm w v, row v, row w] at z
  have : (∑ i, v i) ≤ ∑ i, w i := by linarith only [sq,z]
  simpa only [v,u,div_eq_mul_inv] using this

/-- Symmetric parameter matching in the two applications of Hölder. -/
theorem match_parameters :
    let s : ℝ := 76/10000
    let t := s/(1-s)
    let eta : ℝ := 14/1000
    let beta : ℝ := 173670/268309
    beta*s = 329973/67077250 ∧ beta*(s+t)/2 = (1-beta)*eta ∧ 0 < beta ∧ beta < 1 := by
  norm_num

end EdenKernel
