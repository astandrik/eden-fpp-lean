import Dilation
import RowDigits01

/-! Exact change of radix for a signed three-channel row. -/
namespace EdenForty.Packed
open Finset EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 600000
set_option maxRecDepth 12000
set_option exponentiation.threshold 3000

def inflate01 : ℕ → ℕ → ℕ
  | 0, _ => 0
  | n+1, v => v % 2^256 + inflate01 n (v / 2^256) * (2^1920)

def shorter (n v : Nat) : Nat :=
  if n ≤ 256 then Dilation.fast n v else inflate01 n v

theorem shorter_eq (n v : Nat) : shorter n v = inflate01 n v := by
  unfold shorter
  split
  next h =>
    rw [Dilation.fast_eq n v h]
    clear h
    induction n generalizing v with
    | zero => rfl
    | succ n ih => rw [Dilation.inflate,inflate01,ih]
  · rfl


def count1920 (n : ℕ) : ℕ :=
  (((1 : ℕ) <<< (1920*n)) - 1) / (2^1920-1)

theorem count1920_eq (n : ℕ) : count1920 n = copies01 1920 n := by
  have e : 2^(1920*n) = 1+copies01 1920 n * (2^1920-1) := by
    induction n with
    | zero => simp [copies01]
    | succ n ih =>
      rw [Nat.mul_succ, pow_add, ih, copies01_head]
      generalize copies01 1920 n = c
      norm_num
      ring
  rw [count1920, Nat.shiftLeft_eq, one_mul, e, Nat.add_sub_cancel_left]
  exact Nat.mul_div_cancel _ (by decide)

theorem inflate01_eq (n v : ℕ) :
    (inflate01 n v : ℤ) = packet01 1920 n (fun i ↦ (digit01 256 v i : ℤ)) := by
  induction n generalizing v with
  | zero => simp [inflate01, packet01]
  | succ n ih =>
    rw [inflate01, Nat.cast_add, Nat.cast_mul,
      ih, packet01_head, Nat.cast_pow, Nat.cast_ofNat, mul_comm _ ((2:ℤ)^1920)]
    have e : digit01 256 v 0 = v % 2^256 := by simp [digit01]
    simp only [digit01_next, e]

def lift01 (n w : ℕ) (x : ℤ) : ℤ :=
  let off := ((1 : ℕ) <<< w : ℕ)
  let v := x + (off : ℤ) * FittedInt.repeated n
  (shorter n v.toNat : ℤ) - off * (count1920 n : ℤ)

theorem lift01_eq (n w : ℕ) (x : ℤ) :
    lift01 n w x = packet01 1920 n (fun t ↦ limb n w t x) := by
  rw [lift01, shorter_eq, inflate01_eq, count1920_eq, copies01_cast]
  simp only [packet01, limb, Nat.shiftRight_eq_div_pow, digit01, sub_mul, sum_sub_distrib,
    one_mul, ← mul_sum]

theorem three_channels (f : ℕ → ℤ) (n : ℕ) :
    packet01 640 (3*n) f =
    packet01 1920 n (fun t ↦ f (3*t)) +
      radix * packet01 1920 n (fun t ↦ f (3*t+1)) +
      radix^2 * packet01 1920 n (fun t ↦ f (3*t+2)) := by
  induction n with
  | zero => simp [packet01]
  | succ n ih =>
    have s (b n : ℕ) (f : ℕ → ℤ) :
        packet01 b (n+1) f = packet01 b n f + f n * (2:ℤ)^(b*n) := by
      exact sum_range_succ _ _
    rw [show 3*(n+1) = 3*n+1+1+1 by omega, s, s, s, ih, s, s, s,
      show 3*n+1+1 = 3*n+2 by omega,
      show 640*(3*n+2) = 1920*n+640+640 by omega,
      show 640*(3*n+1) = 1920*n+640 by omega,
      show 640*(3*n) = 1920*n by omega, pow_add, pow_add, pow_add]
    unfold radix
    ring

def rowCell01 (row : Triple) (j : ℕ) : ℤ :=
  limb 133 67 (j/3) (row.atC (j%3))

def liftRow01 (row : Triple) : ℤ :=
  lift01 133 67 row.x + radix * lift01 133 67 row.y + radix^2 * lift01 133 67 row.z

theorem liftRow01_eq (row : Triple) :
    liftRow01 row = packet01 640 399 (rowCell01 row) := by
  have h (n : ℕ) :
      rowCell01 row (3*n) = limb 133 67 n row.x ∧
      rowCell01 row (3*n+1) = limb 133 67 n row.y ∧
      rowCell01 row (3*n+2) = limb 133 67 n row.z := by
    simp only [rowCell01, show 3*n/3 = n by omega, show (3*n+1)/3 = n by omega,
      show (3*n+2)/3 = n by omega, show 3*n%3 = 0 by omega,
      show (3*n+1)%3 = 1 by omega, show (3*n+2)%3 = 2 by omega]
    exact ⟨rfl,rfl,rfl⟩
  rw [show 399 = 3*(133:ℕ) by decide, three_channels]
  simp only [(h _).1, (h _).2.1, (h _).2.2, liftRow01, lift01_eq]

def boundedRow01 (r : Triple) : Bool :=
  small 133 67 r.x && small 133 67 r.y && small 133 67 r.z

theorem boundedRow01_limbs (r : Triple) (h : boundedRow01 r = true) (i : ℕ) (hi : i < 399) :
    |rowCell01 r i| ≤ (2:ℤ)^67 := by
  unfold boundedRow01 at h
  simp only [Bool.and_eq_true] at h
  apply (small_decode 133 67 (r.atC (i%3)) (by decide) ?_).2 _ (by omega)
  rcases show i%3 = 0 ∨ i%3 = 1 ∨ i%3 = 2 by omega with t | t | t
  · rw [t]
    exact h.1.1
  · rw [t]
    exact h.1.2
  · rw [t]
    exact h.2

end EdenForty.Packed
#print axioms EdenForty.Packed.liftRow01_eq
#print axioms EdenForty.Packed.boundedRow01_limbs
