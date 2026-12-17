import ProjectionMass01
import IntImpulse01

/-! Transfer a dyadic envelope certificate to the exact contact matrix.
The matrix error is charged against the actual input masses on both sides. -/

namespace EdenForty
open Finset
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 12000

private theorem cap01_checked (k : Fin 17) :
    0 ≤ EdenPrice.cap k.val ∧
    1000799917193443 * (2 * EdenPrice.cap k.val +
      (134 + (k.val : ℤ)) * 134 * EdenPrice.scaleT^2) ≤
      2 * EdenPrice.scaleQ * EdenPrice.scaleT^2 := by
  revert k
  decide +kernel

theorem projection01_budget (d : ℕ) (hd : d ≤ 16) :
    0 ≤ EdenPrice.cap d ∧
    1000799917193443 * (2 * EdenPrice.cap d +
      (134 + (d : ℤ)) * 134 * EdenPrice.scaleT^2) ≤
      2 * EdenPrice.scaleQ * EdenPrice.scaleT^2 :=
  cap01_checked ⟨d,by omega⟩

private theorem scale_contact01 (I J : Finset ℕ) (A : ℕ → ℕ → ℤ)
    (x y : ℕ → ℤ) (t : ℤ) :
    EdenPrice.contact I J (fun i j ↦ t * A i j) x y = t * EdenPrice.contact I J A x y := by
  unfold EdenPrice.contact
  rw [mul_sum]
  refine sum_congr rfl fun i _ ↦ ?_
  rw [mul_sum]
  refine sum_congr rfl fun j _ ↦ ?_
  ring

theorem projection01_round_error (I J : Finset ℕ) (M A : ℕ → ℕ → ℤ)
    (x y : ℕ → ℤ) (err : ∀ i ∈ I, ∀ j ∈ J,
      2 * |2^72 * M i j - scaleZ01 * A i j| ≤ scaleZ01) :
    2 * EdenPrice.scaleQ * EdenPrice.contact I J M x y ≤
      2 * scaleZ01 * EdenPrice.contact I J A x y +
      (∑ i ∈ I, |x i|) * scaleZ01 * (∑ j ∈ J, |y j|) := by
  rw [← scale_contact01, ← scale_contact01]
  apply EdenPrice.contact_round
  intro i hi j hj
  have h := err i hi j hj
  rw [mul_assoc, mul_assoc, ← mul_sub, abs_mul, abs_of_pos (by decide : (0 : ℤ) < 2)]
  exact h

private theorem projection01_pay (d : ℕ) (hd : d ≤ 16) (z a : ℤ)
    (rounding : 2 * EdenPrice.scaleQ * z ≤ 2 * scaleZ01 * a +
      scaleZ01 * (134+(d:ℤ)) * 134 * (10^52)^2)
    (cert : a * EdenPrice.scaleT^2 ≤ EdenPrice.cap d * (10^52)^2) :
    1000799917193443 * z ≤ scaleZ01 * (10^52)^2 := by
  have paid : 2 * EdenPrice.scaleQ * z * EdenPrice.scaleT^2 ≤
      scaleZ01 * (10^52)^2 * (2 * EdenPrice.cap d +
        (134+(d:ℤ))*134*EdenPrice.scaleT^2) := by
    refine le_trans (mul_le_mul_of_nonneg_right rounding (sq_nonneg _)) ?_
    rw [add_mul, mul_assoc (2 * scaleZ01)]
    refine le_trans (add_le_add
      (mul_le_mul_of_nonneg_left cert (mul_nonneg (by norm_num) scaleZ01_pos.le)) le_rfl) ?_
    exact le_of_eq (by ring)
  have pos : (0 : ℤ) < 2 * EdenPrice.scaleQ * EdenPrice.scaleT^2 := by decide +kernel
  apply le_of_mul_le_mul_right _ pos
  calc
    _ = 1000799917193443 * (2 * EdenPrice.scaleQ * z * EdenPrice.scaleT^2) := by ring
    _ ≤ 1000799917193443 * (scaleZ01 * (10^52)^2 * (2 * EdenPrice.cap d +
        (134+(d:ℤ))*134*EdenPrice.scaleT^2)) :=
      mul_le_mul_of_nonneg_left paid (by norm_num)
    _ = scaleZ01 * (10^52)^2 * (1000799917193443 * (2 * EdenPrice.cap d +
        (134+(d:ℤ))*134*EdenPrice.scaleT^2)) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left (projection01_budget d hd).2
      (mul_nonneg scaleZ01_pos.le (sq_nonneg _))

theorem projected_bound01_of_matrix (d : ℕ) (hd : d ≤ 16) (x y : View) (A : ℕ → ℕ → ℤ)
    (err : ∀ i < 3*(133+d), ∀ j < 399,
      2 * |2^72 * matrixZ01 d i j - scaleZ01 * A i j| ≤ scaleZ01)
    (cert : EdenPrice.Certified EdenPrice.g01 d A) :
    1000799917193443 * EdenPrice.contact (range (3*(133+d))) (range 399)
      (matrixZ01 d) (projection01 x (-(d:ℤ)-61)) (projection01 y (-61)) ≤
      scaleZ01 * (10^52)^2 := by
  have budget := (projection01_budget d hd).1
  have bound := projection01_cap d A cert budget x y
  have target : (EdenPrice.denom^2 : ℤ) = 10^52 := by decide +kernel
  rw [target] at bound
  refine projection01_pay d hd _ _ ?_ bound
  refine le_trans (projection01_round_error _ _ _ _ _ _
    (fun i hi j hj ↦ err i (mem_range.mp hi) j (mem_range.mp hj))) ?_
  refine add_le_add le_rfl ?_
  have lx := projection01_abs_sum x (-(d:ℤ)-61) (133+d)
  have ly := projection01_abs_sum y (-61) 133
  have lz := mul_le_mul_of_nonneg_right lx scaleZ01_pos.le
  refine le_trans (mul_le_mul lz ly (sum_nonneg fun _ _ ↦ abs_nonneg _)
    (mul_nonneg (by positivity) scaleZ01_pos.le)) ?_
  push_cast
  exact le_of_eq (by ring)

theorem projected_bound01 (d : ℕ) (hd : d ≤ 16) (x y : View)
    (cert : EdenPrice.Certified EdenPrice.g01 d (approxZ01 d)) :
    1000799917193443 * EdenPrice.contact (range (3*(133+d))) (range 399)
      (matrixZ01 d) (projection01 x (-(d:ℤ)-61)) (projection01 y (-61)) ≤
      scaleZ01 * (10^52)^2 :=
  projected_bound01_of_matrix d hd x y (approxZ01 d) (fun i _ j _ ↦ approxZ01_error d i j) cert

end EdenForty

#check EdenForty.projected_bound01_of_matrix
#check EdenForty.projected_bound01
#print axioms EdenForty.projection01_round_error
#print axioms EdenForty.projected_bound01_of_matrix
#print axioms EdenForty.projected_bound01
