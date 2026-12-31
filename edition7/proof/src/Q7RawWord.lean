import Q7RawCaps

/-! A broad exact first-pass register, with a signed correction bounded in
each lane before conversion. Bit 696 and above detect overflowing or negative
values, including a borrow out of lane zero. -/
namespace EdenQuad.Raw
open Paid Finset
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 3500000
set_option exponentiation.threshold 300000

def rep (n : ℕ) : ℕ := ((1 <<< (768*n)) - 1) / (2^768 - 1)

def mask (n t : ℕ) : ℕ := rep n * (2^t - 1)

def clear (n : ℕ) (w : ℤ) : Bool :=
  decide (0 ≤ w) && ((w.toNat &&& mask n 696) == w.toNat)

def takeHigh (n : ℕ) (w : ℤ) : ℤ :=
  ((w.toNat >>> 600 &&& mask n 96 : ℕ) : ℤ)

def bias : ℤ := (2^95+2)*2^600

def shifted (v : ℤ) : ℤ := v*q+bias

def biasWord (n : ℕ) (w : ℤ) : ℤ := q*w + bias*(rep n:ℤ)

theorem wide_head (n : ℕ) (f : ℕ → ℤ) :
    wide (n+1) f = f 0 + (2:ℤ)^768*wide n (fun j ↦ f (j+1)) := by
  unfold wide
  rw [sum_range_succ',mul_sum]
  simp only [Nat.mul_zero,pow_zero,mul_one]
  rw [add_comm]
  congr 1
  apply sum_congr rfl
  intro i _
  rw [Nat.mul_succ,pow_add]
  ring

theorem rep_eq (n : ℕ) : (rep n:ℤ) = wide n (fun _ ↦ 1) := by
  have eq : (2:ℤ)^(768*n) - 1 = wide n (fun _ ↦ 1) * ((2:ℤ)^768 - 1) := by
    induction n with
    | zero => simp [wide]
    | succ n ih =>
      rw [wide_head,Nat.mul_succ,pow_add]
      calc
        _ = ((2:ℤ)^(768*n) - 1) * 2^768 + (2^768 - 1) := by ring
        _ = _ := by rw [ih]; ring
  rw [rep,Nat.shiftLeft_eq,one_mul,Int.natCast_ediv,Int.ofNat_sub (by exact Nat.one_le_two_pow),
    Int.ofNat_sub (by decide),Int.natCast_pow,Int.natCast_pow]
  simp only [Nat.cast_ofNat,Nat.cast_one]
  rw [eq,Int.mul_ediv_cancel _ (by decide)]

theorem mask_parts (n t : ℕ) :
    mask (n+1) t = 2^t-1 + 2^768 * mask n t := by
  have eq : rep (n+1) = 1 + 2^768 * rep n := by
    apply Int.ofNat_inj.mp
    rw [rep_eq,wide_head,Int.natCast_add,Int.natCast_mul,rep_eq]
    push_cast
    rfl
  unfold mask
  rw [eq,add_mul,mul_assoc,one_mul]

theorem mask_bounds (n t : ℕ) (h : t < 768) :
    mask (n+1) t % 2^768 = 2^t-1 ∧ mask (n+1) t / 2^768 = mask n t := by
  have lt : (2:ℕ)^t-1 < 2^768 := by
    have e : (2:ℕ)^t < 2^768 := pow_lt_pow_right₀ (by decide) h
    omega
  rw [mask_parts,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt lt,
    Nat.add_mul_div_left _ _ (by decide),Nat.div_eq_of_lt lt,Nat.zero_add]
  exact ⟨rfl,rfl⟩

theorem wide_sum (n : ℕ) (f g : ℕ → ℤ) :
    wide n (fun i ↦ f i + g i) = wide n f + wide n g := by
  simp [wide,add_mul,sum_add_distrib]

theorem wide_diff (n : ℕ) (f g : ℕ → ℤ) :
    wide n (fun i ↦ f i - g i) = wide n f - wide n g := by
  simp [wide,sub_mul,sum_sub_distrib]

theorem wide_scaled (n : ℕ) (c : ℤ) (f : ℕ → ℤ) :
    wide n (fun i ↦ c*f i) = c*wide n f := by
  simp [wide,mul_assoc,mul_sum]

theorem wide_const (n : ℕ) (c : ℤ) : wide n (fun _ ↦ c) = c*(rep n:ℤ) := by
  simpa only [mul_one,rep_eq] using wide_scaled n c (fun _ ↦ 1)

theorem shift_grid (n : ℕ) (f : ℕ → ℤ) :
    biasWord n (wide n f) = wide n (fun k ↦ shifted (f k)) := by
  simp only [shifted,biasWord,wide_sum,wide_const,mul_comm (f _) q,wide_scaled]

theorem shifted_over (v : ℤ) (h : |v| < 2^580) : |shifted v| < 2^767 := by
  have m := denominator
  have a : |v * q| ≤ 2^580 * (2:ℤ)^176 := by
    rw [abs_mul,abs_of_pos m.2.1]
    exact mul_le_mul h.le m.2.2.1.le m.2.1.le (by decide)
  have rel : 2^580 * (2:ℤ)^176 + |bias| < 2^767 := by
    rw [abs_of_nonneg (by decide : 0 ≤ bias)]
    decide +kernel
  exact (abs_add_le _ _).trans_lt ((add_le_add_left a _).trans_lt rel)

theorem shifted_eq (v : ℤ) : shifted v / 2^600 = rounding v + 2^95 := by
  unfold shifted bias rounding
  rw [Int.add_mul_ediv_right _ _ (by decide)]
  ring

end EdenQuad.Raw
#print axioms EdenQuad.Raw.rep_eq
#print axioms EdenQuad.Raw.shift_grid
#print axioms EdenQuad.Raw.shifted_eq
#print axioms EdenQuad.Raw.shifted_over
