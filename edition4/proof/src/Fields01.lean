import Abstract40
import Reconstruct01

/-! Two successive differences reconstruct a bilinear form. A normalized
view commutes with finite sums and constant factors on either side. -/
noncomputable section
namespace EdenForty
open Finset Mixture
set_option autoImplicit false
set_option maxHeartbeats 3500000
set_option maxRecDepth 12000

theorem Boundary01.plus {l : ℤ} {n : ℕ} {f g : Atm → ℝ}
    (hf : Boundary01 l n f) (hg : Boundary01 l n g) :
    Boundary01 l n (fun a ↦ f a + g a) where
  bal := by
    intro t
    linarith only [hf.bal t, hg.bal t]
  low := by
    intro t s h
    rw [hf.low t s h, hg.low t s h]
  high := by
    intro t s h
    rw [hf.high t s h, hg.high t s h, add_zero]

theorem Boundary01.minus {l : ℤ} {n : ℕ} {f g : Atm → ℝ}
    (hf : Boundary01 l n f) (hg : Boundary01 l n g) :
    Boundary01 l n (fun a ↦ f a - g a) where
  bal := by
    intro t
    linarith only [hf.bal t, hg.bal t]
  low := by
    intro t s h
    rw [hf.low t s h, hg.low t s h]
  high := by
    intro t s h
    rw [hf.high t s h, hg.high t s h, sub_zero]

theorem boundary_diff01 {l : ℤ} {n : ℕ} {B : Two}
    (hb : ∀ b, Boundary01 l n (fun a ↦ B a b)) (lo : ℤ) (j : ℕ) :
    Boundary01 l n (fun a ↦ diff01 lo j (B a)) := by
  let t : ℤ := lo + ↑(j/3)
  have hw (z : ℤ) : Boundary01 l n (fun a ↦ weight01 (B a) z) :=
    (hb (some (z,0))).plus (hb (some (z,1)))
  by_cases h : j%3 = 0
  · simp only [diff01, impulse01, h, ↓reduceIte]
    exact (hw t).minus (hw (t+1))
  by_cases g : j%3 = 1
  · simp only [diff01, impulse01, if_neg h, if_pos g]
    exact (hb (some (t,1))).minus (hb (some (t,0)))
  simp only [diff01, impulse01, if_neg h, if_neg g]
  exact (hb (some (t,3))).minus (hb (some (t,2)))

theorem double_diff01 {l r : ℤ} {n m : ℕ} {B : Two}
    (hl : ∀ b, Boundary01 l n (fun a ↦ B a b)) (hr : ∀ a, Boundary01 r m (B a))
    (a b : Atm) :
    (∑ i ∈ range (3*n), ∑ j ∈ range (3*m),
      read01 l i a * diff01 l i (fun t ↦ diff01 r j (B t)) * read01 r j b) = 4 * B a b := by
  rw [sum_comm]
  calc
    _ = ∑ j ∈ range (3*m), 2 * diff01 r j (B a) * read01 r j b := by
      apply sum_congr rfl
      intro j _
      rw [← sum_mul, ← reconstruct01 (boundary_diff01 hl r j) a]
      exact congrArg (fun x ↦ x * read01 r j b) (sum_congr rfl fun i _ ↦ mul_comm _ _)
    _ = 4 * B a b := by
      simp only [mul_assoc]
      rw [← mul_sum, reconstruct01 (hr a) b]
      ring

theorem view01_sum (x : View) (s : Finset ℕ) (f : ℕ → Atm → ℝ) :
    view g01 (fun a ↦ ∑ i ∈ s, f i a) x = ∑ i ∈ s, view g01 (f i) x := by
  rcases x with _ | ⟨i,a⟩
  · rfl
  simp only [view]
  induction s using Finset.induction_on with
  | empty =>
    simp only [sum_empty]
    exact act_const growth01 _ _ 0
  | insert j s hj ih =>
    simp only [sum_insert hj, act_add, ih]

theorem view01_mul (x : View) (c : ℝ) (f : Atm → ℝ) :
    view g01 (fun a ↦ c * f a) x = c * view g01 f x := by
  rcases x with _ | ⟨i,a⟩
  · rfl
  exact act_mul _ c f

theorem view01_mul_right (x : View) (c : ℝ) (f : Atm → ℝ) :
    view g01 (fun a ↦ f a * c) x = view g01 f x * c := by
  simp_rw [mul_comm _ c]
  exact view01_mul _ _ _

theorem double_view01 {l r : ℤ} {n m : ℕ} {B : Two}
    (hl : ∀ b, Boundary01 l n (fun a ↦ B a b)) (hr : ∀ a, Boundary01 r m (B a))
    (x y : View) :
    (∑ i ∈ range (3*n), ∑ j ∈ range (3*m),
      view g01 (read01 l i) x * diff01 l i (fun t ↦ diff01 r j (B t)) *
      view g01 (read01 r j) y) =
      4 * view g01 (fun a ↦ view g01 (B a) y) x := by
  have eq (a : Atm) :
      (∑ i ∈ range (3*n), ∑ j ∈ range (3*m),
        read01 l i a * diff01 l i (fun t ↦ diff01 r j (B t)) * view g01 (read01 r j) y) =
        4 * view g01 (B a) y := by
    have h := congrArg (fun f ↦ view g01 f y) (funext (double_diff01 hl hr a))
    simp only [view01_sum, view01_mul] at h
    exact h
  have h := congrArg (fun f ↦ view g01 f x) (funext eq)
  simp only [view01_sum, view01_mul_right x (view g01 _ y), view01_mul_right x (diff01 _ _ _),
    view01_mul x 4] at h
  exact h

end EdenForty
#print axioms EdenForty.double_view01
