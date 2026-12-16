import LiftRow01
import Magnitude01
import Planes01

/-! Two sign tests compare an entire row at once with the rounded coordinates. -/
namespace EdenForty.Packed
open Finset EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 15000
set_option exponentiation.threshold 1000000

def err01 (d i : ℕ) (r : Triple) (j : ℕ) : ℤ :=
  2 * (2^61 * matrixZ01 d i j - scaleZ01 * rowCell01 r j)

def signed01 (r : Triple) (z : ℤ) : Bool :=
  let b := scaleZ01 * (repeat640 399 : ℤ)
  let e := 2 * (2^61 * z - scaleZ01 * liftRow01 r)
  ok640 399 (b + e) && ok640 399 (b - e)

def accepted01 (r : Triple) (z : ℤ) : Bool := boundedRow01 r && signed01 r z

theorem err01_mag (d i j : ℕ) (r : Triple) (hd : d ≤ 16) (hi : i < 3*(133+d))
    (hj : j < 399) (hb : boundedRow01 r = true) :
    |scaleZ01 + err01 d i r j| < (2:ℤ)^639 ∧
    |scaleZ01 - err01 d i r j| < (2:ℤ)^639 := by
  have a := abs_lt.mp (matrix_bound01 d i j hd hi hj)
  have b := abs_le.mp (boundedRow01_limbs r hb j hj)
  rw [abs_lt, abs_lt]
  norm_num [err01, scaleZ01_eq] at a b ⊢
  omega

theorem err01_pack (d i : ℕ) (r : Triple) :
    packet01 640 399 (err01 d i r) =
      2 * (2^61 * target d i - scaleZ01 * liftRow01 r) := by
  rw [target_pow, liftRow01_eq]
  simp only [packet01, err01, Finset.mul_sum, Finset.sum_sub_distrib,
    mul_sub, sub_mul, mul_assoc]

theorem const01_pack :
    packet01 640 399 (fun _ ↦ scaleZ01) = scaleZ01 * (repeat640 399 : ℤ) := by
  rw [repeat640_eq, copies01_cast]
  simp only [packet01, one_mul, Finset.mul_sum]

theorem signed01_sound (d i : ℕ) (r : Triple) (z : ℤ) (hd : d ≤ 16)
    (hi : i < 3*(133+d)) (rep : target d i ≡ z [ZMOD radix^399])
    (hb : boundedRow01 r = true) (h : signed01 r z = true) (j : ℕ) (hj : j < 399) :
    2 * |2^61 * matrixZ01 d i j - scaleZ01 * rowCell01 r j| ≤ scaleZ01 := by
  have e : packet01 640 399 (err01 d i r) ≡ 2 * (2^61 * z - scaleZ01 * liftRow01 r)
      [ZMOD radix^399] := by
    rw [err01_pack]
    exact ((rep.mul_left (2^61)).sub (Int.ModEq.refl _)).mul_left 2
  have a := (Int.ModEq.refl (n := radix^399) (scaleZ01 * (repeat640 399 : ℤ))).add e
  have b := (Int.ModEq.refl (n := radix^399) (scaleZ01 * (repeat640 399 : ℤ))).sub e
  rw [← const01_pack] at a b
  have u : packet01 640 399 (fun k ↦ scaleZ01 + err01 d i r k) =
      packet01 640 399 (fun _ ↦ scaleZ01) + packet01 640 399 (err01 d i r) := by
    simp only [packet01, add_mul, sum_add_distrib]
  have v : packet01 640 399 (fun k ↦ scaleZ01 - err01 d i r k) =
      packet01 640 399 (fun _ ↦ scaleZ01) - packet01 640 399 (err01 d i r) := by
    simp only [packet01, sub_mul, sum_sub_distrib]
  rw [← u] at a
  rw [← v] at b
  rw [const01_pack] at a b
  simp only [signed01, Bool.and_eq_true] at h
  have lower := ok640_nonneg 399 _ _ (fun t ht ↦ (err01_mag d i t r hd hi ht hb).1)
    a h.1 j hj
  have upper := ok640_nonneg 399 _ _ (fun t ht ↦ (err01_mag d i t r hd hi ht hb).2)
    b h.2 j hj
  have two (x : ℤ) : 2 * |x| = |2*x| := by
    rw [abs_mul, abs_of_pos (by decide : (0:ℤ)<2)]
  rw [two, abs_le]
  change -scaleZ01 ≤ err01 d i r j ∧ err01 d i r j ≤ scaleZ01
  omega

theorem accepted01_sound (d i : ℕ) (r : Triple) (z : ℤ) (hd : d ≤ 16)
    (hi : i < 3*(133+d)) (rep : target d i ≡ z [ZMOD radix^399])
    (h : accepted01 r z = true) (j : ℕ) (hj : j < 399) :
    2 * |2^61 * matrixZ01 d i j - scaleZ01 * rowCell01 r j| ≤ scaleZ01 := by
  rw [accepted01, Bool.and_eq_true] at h
  exact signed01_sound d i r z hd hi rep h.1 h.2 j hj

end EdenForty.Packed
#print axioms EdenForty.Packed.accepted01_sound
