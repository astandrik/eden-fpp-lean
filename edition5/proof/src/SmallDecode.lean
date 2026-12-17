import PriceDigits

/-! The mask enforces both the absence of higher digits and the signed
magnitude bound of each local coefficient. -/
namespace EdenPrice
open Finset EdenFitted
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 12000

def packet01 (b n : ℕ) (f : ℕ → ℤ) : ℤ :=
  ∑ k ∈ range n, f k * (2:ℤ)^(b*k)

def copies01 (b n : ℕ) : ℕ :=
  ∑ k ∈ range n, (2:ℕ)^(b*k)

def digit01 (b v i : ℕ) : ℕ := v / (2^(b*i)) % 2^b

theorem packet01_head (b n : ℕ) (f : ℕ → ℤ) :
    packet01 b (n+1) f = f 0 + (2:ℤ)^b * packet01 b n (fun i ↦ f (i+1)) := by
  unfold packet01
  rw [sum_range_succ', mul_sum]
  simp only [Nat.mul_zero, pow_zero, mul_one]
  rw [add_comm]
  congr 1
  apply sum_congr rfl
  intro i _
  rw [Nat.mul_succ, pow_add]
  ring

theorem copies01_head (b n : ℕ) :
    copies01 b (n+1) = 1 + 2^b * copies01 b n := by
  unfold copies01
  rw [sum_range_succ', mul_sum]
  simp only [Nat.mul_zero, pow_zero]
  rw [add_comm]
  congr 1
  apply sum_congr rfl
  intro i _
  rw [Nat.mul_succ, pow_add, mul_comm]

theorem copies01_cast (b n : ℕ) : (copies01 b n : ℤ) =
    packet01 b n (fun _ ↦ 1) := by
  simp [copies01, packet01]

theorem digit01_next (b v i : ℕ) :
    digit01 b v (i+1) = digit01 b (v/2^b) i := by
  unfold digit01
  rw [Nat.div_div_eq_div_mul, Nat.mul_succ, add_comm (b*i), pow_add]

theorem bits01_decode (b n t v : ℕ) (ht : t < 2^b)
    (h : v &&& (t * copies01 b n) = v) :
    (v : ℤ) = packet01 b n (fun i ↦ (digit01 b v i : ℤ)) ∧
    ∀ i < n, digit01 b v i ≤ t := by
  induction n generalizing v with
  | zero =>
    simp [copies01] at h
    simp [packet01, h.symm]
  | succ n ih =>
    have split : t * copies01 b (n+1) = t + 2^b * (t * copies01 b n) := by
      rw [copies01_head]
      ring
    have head : (t * copies01 b (n+1)) % 2^b = t := by
      rw [split, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt ht]
    have rest : (t * copies01 b (n+1)) / 2^b = t * copies01 b n := by
      rw [split, Nat.add_mul_div_left _ _ (by positivity), Nat.div_eq_of_lt ht, zero_add]
    have lo := congrArg (fun x : ℕ ↦ x % 2^b) h
    have hi := congrArg (fun x : ℕ ↦ x / 2^b) h
    rw [Nat.and_mod_two_pow, head] at lo
    rw [Nat.and_div_two_pow, rest] at hi
    obtain ⟨e,ds⟩ := ih _ hi
    have hz : digit01 b v 0 = v % 2^b := by simp [digit01]
    constructor
    · rw [packet01_head, hz]
      simp only [digit01_next]
      rw [← e]
      exact_mod_cast (Nat.mod_add_div v (2^b)).symm
    · intro i h1
      cases i with
      | zero =>
        rw [hz]
        exact le_trans (le_of_eq lo.symm) Nat.and_le_right
      | succ k =>
        rw [digit01_next]
        exact ds k (by omega)

theorem offset01_decode (b n k : ℕ) (x : ℤ) (hk : 2*k-1 < 2^b)
    (p : 0 ≤ x + k * (copies01 b n : ℤ))
    (q : (x + k * (copies01 b n : ℤ)).toNat &&& ((2*k-1) * copies01 b n) =
        (x + k * (copies01 b n : ℤ)).toNat) :
    let f := fun t ↦ (digit01 b (x + k * (copies01 b n : ℤ)).toNat t : ℤ) - k
    x = packet01 b n f ∧ ∀ t < n, |f t| ≤ (k : ℤ) := by
  obtain ⟨e,h⟩ := bits01_decode b n _ _ hk q
  rw [Int.toNat_of_nonneg p] at e
  constructor
  · rw [packet01]
    simp only [sub_mul, sum_sub_distrib, ← mul_sum]
    unfold packet01 at e
    rw [← e]
    have c : (copies01 b n : ℤ) = ∑ i ∈ range n, (2:ℤ)^(b*i) := by simp [copies01]
    rw [c, add_sub_cancel_right]
  · intro t ht
    have u := h t ht
    dsimp
    rw [abs_le]
    omega

theorem repeated01 (n : ℕ) : FittedInt.repeated n = (copies01 256 n : ℤ) := by
  rw [repeated_series, copies01_cast]
  rfl

theorem small_decode (n w : ℕ) (x : ℤ) (hw : w ≤ 254) (hs : small n w x = true) :
    x = series n (fun t ↦ limb n w t x) ∧ ∀ t < n, |limb n w t x| ≤ (2:ℤ)^w := by
  have h : (2:ℕ)^w ≤ 2^254 := Nat.pow_le_pow_right (by decide) hw
  have hk : 2*((1:ℕ) <<< w)-1 < 2^256 := by
    rw [Nat.shiftLeft_eq, one_mul]
    omega
  unfold small at hs
  simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, repeated01, Int.toNat_natCast] at hs
  have z := offset01_decode 256 n _ x hk hs.1 hs.2
  simpa only [limb, Nat.shiftRight_eq_div_pow, digit01, repeated01, Nat.shiftLeft_eq, one_mul,
    Nat.cast_pow, Nat.cast_ofNat, packet01, series] using z

end EdenPrice
#print axioms EdenPrice.small_decode
