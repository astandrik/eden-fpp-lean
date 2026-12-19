import W6Core
import Series

/-! Signed contact certificates. The two joint terms may be verified independently
on each rectangle of the exterior profile product. -/
namespace Signed1184
open Finset
set_option autoImplicit false
set_option maxRecDepth 12000
set_option maxHeartbeats 4200000

abbrev Column := ℕ → ℤ
abbrev Matrix := ℕ → ℕ → ℤ

/-- Raw score on the projected coordinates, at the original scale.
In particular M is not replaced by the sum of the truncated coefficients. -/
def value (d : ℕ) (p q : Column) (A : Matrix) (g h : Column) : ℤ :=
  (∑ i ∈ range (nx d), p i * ((∑ j ∈ range ny, A i j * q j) + M * h i)) +
    M * (∑ j ∈ range ny, q j * g j)

theorem score_pos (d : ℕ) (p q : Column) (A X Y : Matrix) (g h : Column)
    (hp : ∀ i < nx d, 0 ≤ p i) (hq : ∀ j < ny, 0 ≤ q j)
    (dom : ∀ i < nx d, ∀ j < ny, X i j + Y j i ≤ A i j)
    (xt : ∀ i < nx d, p i ≠ 0 → 0 ≤ (∑ j ∈ range ny, X i j * q j) + M * h i)
    (yt : ∀ j < ny, q j ≠ 0 → 0 ≤ (∑ i ∈ range (nx d), Y j i * p i) + M * g j) :
    0 ≤ value d p q A g h := by
  have hx : 0 ≤ ∑ i ∈ range (nx d),
      p i * ((∑ j ∈ range ny, X i j * q j) + M * h i) := by
    apply sum_nonneg
    intro i hi
    by_cases z : p i = 0
    · simp [z]
    exact mul_nonneg (hp i (mem_range.mp hi)) (xt i (mem_range.mp hi) z)
  have hy : 0 ≤ ∑ j ∈ range ny,
      q j * ((∑ i ∈ range (nx d), Y j i * p i) + M * g j) := by
    apply sum_nonneg
    intro j hj
    by_cases z : q j = 0
    · simp [z]
    exact mul_nonneg (hq j (mem_range.mp hj)) (yt j (mem_range.mp hj) z)
  refine le_trans (add_nonneg hx hy) ?_
  unfold value
  simp only [mul_add, sum_add_distrib, mul_sum]
  rw [sum_comm (s := range ny) (t := range (nx d))]
  have ht : (∑ i ∈ range (nx d), ∑ j ∈ range ny, p i * (X i j * q j)) +
      (∑ i ∈ range (nx d), ∑ j ∈ range ny, q j * (Y j i * p i)) ≤
      ∑ i ∈ range (nx d), ∑ j ∈ range ny, p i * (A i j * q j) := by
    simp only [← sum_add_distrib]
    refine sum_le_sum fun i hi ↦ sum_le_sum fun j hj ↦ ?_
    have h0 := mul_le_mul_of_nonneg_left
      (mul_le_mul_of_nonneg_right (dom i (mem_range.mp hi) j (mem_range.mp hj))
        (hq j (mem_range.mp hj))) (hp i (mem_range.mp hi))
    linarith only [h0]
  have hz : (∑ j ∈ range ny, q j * (M * g j)) =
      ∑ j ∈ range ny, M * (q j * g j) := by
    exact sum_congr rfl (fun _ _ ↦ by ring)
  linarith only [ht,hz]

theorem fullSigns
    (w : ∀ d n i, i < nx d → 0 ≤ weight d n i)
    (cert : ∀ d u v l r : ℕ, d < 21 → u < 11 → v < 11 → (d = 0 → u ≤ v) →
       admissible d l → admissible 0 r →
       ∃ X Y : Matrix,
         (∀ i < nx d, ∀ j < ny, X i j + Y j i ≤ c d u v i j) ∧
         (∀ i < nx d, weight d l i ≠ 0 →
           0 ≤ (∑ j ∈ range ny, X i j * weight 0 r j) + M * t3 d u v r i) ∧
         (∀ j < ny, weight 0 r j ≠ 0 →
           0 ≤ (∑ i ∈ range (nx d), Y j i * weight d l i) + M * t2 d u v l j)) :
    Signs := by
  intro d u v l r hd hu hv hs hl hr
  obtain ⟨X,Y,e,a,b⟩ := cert d u v l r hd hu hv hs hl hr
  exact score_pos d (weight d l) (weight 0 r) (c d u v) X Y
    (t2 d u v l) (t3 d u v r) (w d l) (w 0 r) e a b

theorem weight_expansion (d n i : ℕ) (hi : i < nx d) (hn : n ≠ 0) :
    weight d n i = ∑ k ∈ range 78, if slot n k = i then atomMass n k else 0 := by
  rw [weight,if_pos hi,if_neg hn]
  have he : (List.range 78).toFinset = range 78 := by ext; simp
  rw [← he, List.sum_toFinset _ List.nodup_range, List.sum_eq_foldl, List.foldl_map]

theorem window {d n : ℕ} (hn : n ≠ 0) (f : Column) :
    (∑ i ∈ range (nx d), f i * weight d n i) =
    ∑ k ∈ range 78, atomMass n k *
      (if slot n k < nx d then f (slot n k) else 0) := by
  calc
    _ = ∑ i ∈ range (nx d), ∑ k ∈ range 78,
        if slot n k = i then atomMass n k * f i else 0 := by
      refine sum_congr rfl fun i hi ↦ ?_
      rw [weight_expansion d n i (mem_range.mp hi) hn,mul_sum]
      exact sum_congr rfl fun k _ ↦ by split <;> ring
    _ = _ := by
      rw [sum_comm]
      refine sum_congr rfl fun k _ ↦ ?_
      simp only [sum_ite_eq,mem_range]
      split <;> simp

theorem blankPrice (d : ℕ) (f : Column) :
    (∑ i ∈ range (nx d), f i * weight d 0 i) = f 0 * M := by
  have hp : 0 < nx d := by unfold nx; omega
  rw [sum_eq_single_of_mem 0 (mem_range.mpr hp)]
  · simp [weight,hp]
  · intro i hi ne
    simp [weight,mem_range.mp hi,ne]

theorem bounded_jet {x y p q a b : ℤ}
    (hx : p ≤ x) (hx' : x ≤ p+a) (hy : q ≤ y) (hy' : y ≤ q+b) :
    p*q + min p 0 * b + min q 0 * a ≤ x*y := by
  have n := mul_nonneg (sub_nonneg.mpr hx) (sub_nonneg.mpr hy)
  have f : min p 0 * b ≤ p * (y-q) :=
    (mul_le_mul_of_nonpos_left (by linarith : y-q ≤ b) (min_le_right p 0)).trans
      (mul_le_mul_of_nonneg_right (min_le_left p 0) (sub_nonneg.mpr hy))
  have g : min q 0 * a ≤ q * (x-p) :=
    (mul_le_mul_of_nonpos_left (by linarith : x-p ≤ a) (min_le_right q 0)).trans
      (mul_le_mul_of_nonneg_right (min_le_left q 0) (sub_nonneg.mpr hx))
  linarith only [n,f,g]

end Signed1184
#print axioms Signed1184.score_pos
#print axioms Signed1184.fullSigns
#print axioms Signed1184.weight_expansion
#print axioms Signed1184.window
#print axioms Signed1184.blankPrice
#print axioms Signed1184.bounded_jet
