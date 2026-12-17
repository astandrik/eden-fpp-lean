import BandScalar
import BandLift
import SpreadRows01

/-! Packed signed inequalities for the actual numerator. No rounded matrix for d.
Division of a 256-bit series by two proposes a triple. Its numerical interpretation
is never assumed; goodTriple01 and inTriple01 recheck both proposed witnesses. -/
namespace EdenForty.Packed.Band
open Finset EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

def low (c r : Triple) : Triple :=
  ⟨(c.x-r.x)/2, (c.y-r.y)/2, (c.z-r.z)/2⟩

def high (c r : Triple) : Triple :=
  ⟨(c.x+r.x)/2, (c.y+r.y)/2, (c.z+r.z)/2⟩

def admitted (c r : Triple) : Bool :=
  (goodTriple01 c && goodTriple01 r) &&
  ((goodTriple01 (low c r) && inTriple01 (low c r) c r) &&
   (goodTriple01 (high c r) && inTriple01 (high c r) c r))

def lowerWord (l : Triple) : ℤ :=
  unitK * (2 * widen l - (repeat640 399 : ℤ))

def upperWord (u : Triple) : ℤ :=
  unitK * (2 * widen u + (repeat640 399 : ℤ))

def test (c r : Triple) (z : ℤ) : Bool :=
  ok640 399 (z-lowerWord (low c r)) && ok640 399 (upperWord (high c r)-z)

def loDigits (d i : ℕ) (l : Triple) (j : ℕ) : ℤ :=
  matrixZ01 d i j - unitK * (2 * rowCell01 l j - 1)

def hiDigits (d i : ℕ) (u : Triple) (j : ℕ) : ℤ :=
  unitK * (2 * rowCell01 u j + 1) - matrixZ01 d i j

theorem pack_lo (d i : ℕ) (l : Triple) :
    packet01 640 399 (loDigits d i l) = target d i - lowerWord l := by
  rw [target_pow, lowerWord, widen_eq, liftRow01_eq, repeat640_eq, copies01_cast]
  simp only [packet01, loDigits, Finset.mul_sum, Finset.sum_sub_distrib,
    mul_sub, sub_mul, mul_assoc, one_mul]

theorem pack_hi (d i : ℕ) (u : Triple) :
    packet01 640 399 (hiDigits d i u) = upperWord u - target d i := by
  rw [target_pow, upperWord, widen_eq, liftRow01_eq, repeat640_eq, copies01_cast]
  simp only [packet01, hiDigits, Finset.mul_sum, Finset.sum_add_distrib,
    Finset.sum_sub_distrib, mul_add, add_mul, sub_mul, mul_assoc, one_mul]

theorem digit_bounds (d i j : ℕ) (p : Triple) (hd : d ≤ 16)
    (hi : i < 3*(133+d)) (hj : j < 399) (ok : goodTriple01 p = true) :
    |loDigits d i p j| < (2:ℤ)^639 ∧ |hiDigits d i p j| < (2:ℤ)^639 := by
  have hm := abs_lt.mp (matrix_bound01 d i j hd hi hj)
  have hp := abs_le.mp (boundedRow01_limbs p ok j hj)
  rw [abs_lt, abs_lt]
  norm_num [loDigits, hiDigits, unitK] at hm hp ⊢
  omega

def pick (d i : ℕ) (c r : Triple) (j : ℕ) : ℤ :=
  clipped (rowCell01 (low c r) j) (rowCell01 (high c r) j) (approxZ01 d i j)

theorem test_sound (d i : ℕ) (c r : Triple) (z : ℤ)
    (hd : d ≤ 16) (hi : i < 3*(133+d))
    (valid : admitted c r = true) (rep : target d i ≡ z [ZMOD radix^399])
    (ok : test c r z = true) (j : ℕ) (hj : j < 399) :
    RoundOK (matrixZ01 d i j) (pick d i c r j) ∧
    |2*pick d i c r j - rowCell01 c j| ≤ rowCell01 r j := by
  simp only [admitted, Bool.and_eq_true] at valid
  obtain ⟨⟨hc,hr⟩,⟨hl,el⟩,hu,eu⟩ := valid
  rw [test, Bool.and_eq_true] at ok
  have left : packet01 640 399 (loDigits d i (low c r)) ≡
      z - lowerWord (low c r) [ZMOD radix^399] := by
    rw [pack_lo]
    exact rep.sub (Int.ModEq.refl _)
  have right : packet01 640 399 (hiDigits d i (high c r)) ≡
      upperWord (high c r) - z [ZMOD radix^399] := by
    rw [pack_hi]
    exact (Int.ModEq.refl _).sub rep
  have bot := ok640_nonneg 399 _ _ (fun k hk ↦ (digit_bounds d i k _ hd hi hk hl).1)
    left ok.1 j hj
  have top := ok640_nonneg 399 _ _ (fun k hk ↦ (digit_bounds d i k _ hd hi hk hu).2)
    right ok.2 j hj
  exact clipped_sound (matrixZ01 d i j) (rowCell01 c j) (rowCell01 r j)
    (rowCell01 (low c r) j) (rowCell01 (high c r) j) (approxZ01 d i j)
    (inTriple01_sound _ _ _ hl hc hr el j hj)
    (inTriple01_sound _ _ _ hu hc hr eu j hj)
    (approxZ01_error d i j) (sub_nonneg.mp bot) (sub_nonneg.mp top)

theorem pad_sound (c r : Triple) (valid : admitted c r = true)
    (zero : inTriple01 zeroTriple01 c r = true) (j : ℕ) (hj : j < 399) :
    |2*(0:ℤ) - rowCell01 c j| ≤ rowCell01 r j := by
  simp only [admitted, Bool.and_eq_true] at valid
  have b := inTriple01_sound zeroTriple01 c r (by decide +kernel)
    valid.1.1 valid.1.2 zero j hj
  change |2 * rowCell01 zeroTriple01 j - rowCell01 c j| ≤ rowCell01 r j at b
  have zeroCell : rowCell01 zeroTriple01 j = 0 := by
    have hj0 : zeroTriple01.atC (j%3) = 0 := by
      unfold Triple.atC zeroTriple01
      split <;> rfl
    rw [rowCell01, hj0]
    exact zero_limb01 ⟨j/3, by omega⟩
  rwa [zeroCell] at b

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.pack_lo
#print axioms EdenForty.Packed.Band.pack_hi
#print axioms EdenForty.Packed.Band.test_sound
#print axioms EdenForty.Packed.Band.pad_sound
