import Balanced01
import Fields01
import IntImpulse01
import Projection01
import Finite40

/-! The coordinate matrix and its common denominator give the exact marked contact. -/
noncomputable section
namespace EdenForty
open Finset
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 12000

theorem boundary_left01 (d : ℕ) (b : Atm) :
    Boundary01 (-(d:ℤ)-61) (133+d)
      (fun a ↦ contact g01 join01 edge01 (-(d:ℤ)) 0 a b) where
  bal := bal01_contact_left _ _ _
  low := fun x s h ↦ contact01_first_low _ _ _ _ _ h
  high := fun x s h ↦ contact01_first_high _ _ _ _ _ (by omega)

theorem boundary_right01 (d : ℕ) (a : Atm) :
    Boundary01 (-61) 133 (contact g01 join01 edge01 (-(d:ℤ)) 0 a) where
  bal := bal01_contact _ _ _
  low := fun x s h ↦ contact01_second_low _ _ _ _ _ (by omega)
  high := fun x s h ↦ contact01_second_high _ _ _ _ _ (by omega)

theorem diff01_cast (lo : ℤ) (i : ℕ) (f : Atm → ℤ) (s : ℝ) :
    diff01 lo i (fun a ↦ (f a : ℝ) / s) = (diffZ01 lo i f : ℝ) / s := by
  unfold diff01 diffZ01 impulse01 impulseZ01
  split_ifs <;> simp only [weight01, weightZ01, Int.cast_add, Int.cast_sub] <;> ring

theorem diff01_matrix (d i j : ℕ) :
    diff01 (-(d:ℤ)-61) i (fun a ↦ diff01 (-61) j
      (contact g01 join01 edge01 (-(d:ℤ)) 0 a)) =
      (matrixZ01 d i j : ℝ) / cd01 := by
  have point (a : Atm) :
      contact g01 join01 edge01 (-(d:ℤ)) 0 a =
      fun b ↦ (contactInt01 (-(d:ℤ)) 0 a b : ℝ) / cd01 :=
    funext fun b ↦ contact01_eq _ _ _ b
  simp only [point, diff01_cast, matrixZ01]

theorem reading01 (x : View) (l : ℤ) (i : ℕ) :
    view g01 (read01 l i) x = (projection01 x l i : ℝ) / 10^52 :=
  view01_projection x l i

def contracted01 (d : ℕ) (x y : View) : ℤ :=
  EdenPrice.contact (range (3*(133+d))) (range 399) (matrixZ01 d)
    (projection01 x (-(d:ℤ)-61)) (projection01 y (-61))

theorem contact01_exact (d : ℕ) (x y : View) :
    pairPrice01 (-(d:ℤ)) 0 x y =
      (contracted01 d x y : ℝ) / ((scaleZ01 : ℝ) * (10^52)^2) := by
  have t := double_view01 (boundary_left01 d) (boundary_right01 d) x y
  simp only [diff01_matrix, reading01] at t
  change _ = 4 * pairPrice01 (-(d:ℤ)) 0 x y at t
  have p : (cd01 : ℝ) ≠ 0 := cd01_pos.ne'
  rw [eq_div_iff (mul_ne_zero (by exact_mod_cast scaleZ01_pos.ne') (by norm_num))]
  rw [scaleZ01, Int.cast_mul, Int.cast_ofNat]
  rw [show ∀ a b c : ℝ, a*(4*b*c) = 4*a*(b*c) from fun a b c ↦ by ring, ← t]
  unfold contracted01 EdenPrice.contact
  simp only [Finset.sum_mul, Int.cast_sum, Int.cast_mul]
  refine Finset.sum_congr rfl fun i _ ↦ Finset.sum_congr rfl fun j _ ↦ ?_
  field_simp

theorem of_contracted01 (d : ℕ) (x y : View)
    (h : 1000799917193443 * contracted01 d x y ≤ scaleZ01 * (10^52)^2) :
    pairPrice01 (-(d:ℤ)) 0 x y ≤ 1/1000799917193443 := by
  have hp : (0:ℝ) < scaleZ01 := by exact_mod_cast scaleZ01_pos
  rw [contact01_exact]
  apply (div_le_div_iff₀ (by positivity) (by norm_num)).mpr
  rw [one_mul, mul_comm]
  exact_mod_cast h

end EdenForty
#print axioms EdenForty.contact01_exact
#print axioms EdenForty.of_contracted01
