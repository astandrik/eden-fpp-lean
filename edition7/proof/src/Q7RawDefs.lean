import Q7TInteger

/-! Raw contact arithmetic. A full comparison starts with the exact
integer numerator at scale 4·10^156. The projection consumes a rounded
upper coefficient at scale 2^95, never a clipped value. -/
namespace EdenQuad.Raw
open Paid Finset
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 4500000
set_option exponentiation.threshold 300000

def q : ℤ := 2^695 / cd01

def rounding (v : ℤ) : ℤ := (v*q)/2^600 + 2

def above (i j : Row) (a b : Atm) : ℤ := rounding (contactInt01 i j a b)

def atRow (d m n : ℕ) (x : ℤ) (s t : Fin 4) (k : ℕ) : ℤ :=
  contactInt01 ⟨-(d:ℤ),m⟩ ⟨0,n⟩ (some (x,s)) (some ((k:ℤ)-29,t))

def atCap (d m n : ℕ) (x : ℤ) (s t : Fin 4) (k : ℕ) : ℤ :=
  above ⟨-(d:ℤ),m⟩ ⟨0,n⟩ (some (x,s)) (some ((k:ℤ)-29,t))

def series (n : ℕ) (f : ℕ → ℤ) : ℤ :=
  ∑ k ∈ range n, f k * (2:ℤ)^(256*k)

def wide (n : ℕ) (f : ℕ → ℤ) : ℤ :=
  ∑ k ∈ range n, f k * (2:ℤ)^(768*k)

def intended (d m n : ℕ) (x : ℤ) (s t : Fin 4) :=
  series 69 (atCap d m n x s t)

def central (d m n : ℕ) : Prop :=
  d ≤ 16 ∧ m ≤ 3 ∧ n ≤ 3 ∧ (d = 0 → m ≤ n) ∧ (d = 16 → m = 0)

def window (d : ℕ) (x : ℤ) : Prop :=
  -(d:ℤ)-29 ≤ x ∧ x ≤ 39

theorem denominator : 0 < cd01 ∧ 0 < q ∧ q < 2^176 ∧
    0 ≤ 2^695 - q*cd01 ∧ 2^695-q*cd01 < cd01 := by
  decide +kernel

theorem rounding_upper (v : ℤ) (h : |v| < 2^580) :
    v * 2^95 ≤ rounding v * cd01 := by
  have m := denominator
  have low : v * (2^695 - q*cd01) ≤ (2:ℤ)^600 * cd01 := by
    have peak := (abs_lt.mp h).2.le
    have t := mul_le_mul_of_nonneg_right peak m.2.2.2.1
    have hi := mul_le_mul_of_nonneg_left m.2.2.2.2.le (show 0 ≤ (2:ℤ)^580 by decide)
    exact (t.trans hi).trans (mul_le_mul_of_nonneg_right (by decide) m.1.le)
  have r : v*q < (v*q / 2^600 + 1)*2^600 := by
    exact (Int.ediv_lt_iff_lt_mul (by decide : (0:ℤ) < 2^600)).mp
      (lt_add_one (v*q/2^600))
  have out := mul_le_mul_of_nonneg_right r.le m.1.le
  unfold rounding
  apply le_of_mul_le_mul_right _ (by decide : (0:ℤ) < 2^600)
  linarith only [out,low]

end EdenQuad.Raw
#print axioms EdenQuad.Raw.rounding_upper
