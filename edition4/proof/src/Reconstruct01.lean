import BalCore01
import Position01

/-! Reconstruction on the four signed axes. A difference row is two times
the corresponding unit-coordinate functional on the balanced subspace. -/
noncomputable section
namespace EdenForty
open Finset
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 8192

def weight01 (f : Atm → ℝ) (t : ℤ) : ℝ := f (some (t,0)) + f (some (t,1))

def impulse01 (f : Atm → ℝ) (t : ℤ) (c : ℕ) : ℝ :=
  if c = 0 then weight01 f t - weight01 f (t+1)
  else if c = 1 then f (some (t,1)) - f (some (t,0))
  else f (some (t,3)) - f (some (t,2))

def partial01 (f : Atm → ℝ) (t : ℤ) : Atm → ℝ
  | none => 2 * f none - weight01 f t
  | some (x,s) => if x < t then 2 * f (some (x,s)) - weight01 f t else 0

def read01 (lo : ℤ) (i : ℕ) (a : Atm) : ℝ :=
  pos01 a (lo + ↑(i/3)) (i%3)

def diff01 (lo : ℤ) (i : ℕ) (f : Atm → ℝ) : ℝ :=
  impulse01 f (lo + ↑(i/3)) (i%3)

def increments01 (lo : ℤ) (f : Atm → ℝ) (a : Atm) (i : ℕ) : ℝ :=
  diff01 lo i f * read01 lo i a

theorem partial01_step (f : Atm → ℝ) (h : Bal01 f) (t : ℤ) (a : Atm) :
    partial01 f t a + impulse01 f t 0 * (pos01 a t 0 : ℝ) +
        impulse01 f t 1 * (pos01 a t 1 : ℝ) + impulse01 f t 2 * (pos01 a t 2 : ℝ) =
      partial01 f (t+1) a := by
  rcases a with _ | ⟨x,s⟩
  · norm_num [pos01, impulse01, partial01]
  rcases lt_trichotomy x t with l | l | l
  · have lt : x < t + 1 := by omega
    simp [pos01, impulse01, partial01, l, lt, l.le, l.ne]
  · subst x
    have b := h t
    have hs : s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3 := by omega
    rcases hs with rfl | rfl | rfl | rfl <;>
      norm_num [pos01, partial01, weight01, impulse01] <;> linarith only [b]
  · have hn : ¬ x < t + 1 := by omega
    simp [pos01, partial01, not_lt.mpr l.le, hn, not_le.mpr l, l.ne']

theorem partial01_sum (f : Atm → ℝ) (h : Bal01 f) (l : ℤ) (n : ℕ) (a : Atm) :
    partial01 f l a + ∑ i ∈ range (3*n), increments01 l f a i =
      partial01 f (l+n) a := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [show 3*(n+1) = 3*n+1+1+1 by omega, sum_range_succ, sum_range_succ, sum_range_succ,
      ← add_assoc, ← add_assoc, ← add_assoc, ih, Nat.cast_succ, ← add_assoc l]
    have step (k : ℕ) (hk : k < 3) :
        increments01 l f a (3*n+k) =
        impulse01 f (l+n) k * (pos01 a (l+n) k : ℝ) := by
      simp only [increments01, read01, diff01, show (3*n+k)/3 = n by omega,
        show (3*n+k)%3 = k by omega]
    rw [show 3*n+1+1 = 3*n+2 by omega, step 2 (by decide), step 1 (by decide)]
    have h0 := step 0 (by decide)
    rw [Nat.add_zero] at h0
    rw [h0]
    exact partial01_step f h _ _

structure Boundary01 (l : ℤ) (n : ℕ) (f : Atm → ℝ) : Prop where
  bal : Bal01 f
  low : ∀ (x : ℤ) (s : Fin 4), x ≤ l → f (some (x,s)) = f none
  high : ∀ (x : ℤ) (s : Fin 4), l+n ≤ x → f (some (x,s)) = 0

theorem reconstruct01 {l : ℤ} {n : ℕ} {f : Atm → ℝ}
    (ok : Boundary01 l n f) (a : Atm) :
    ∑ i ∈ range (3*n), diff01 l i f * read01 l i a = 2*f a := by
  have h := partial01_sum f ok.bal l n a
  have lo : partial01 f l a = 0 := by
    rcases a with _ | ⟨x,s⟩
    · rw [partial01, weight01, ok.low l 0 le_rfl, ok.low l 1 le_rfl]
      ring
    rw [partial01]
    split
    · rename_i hx
      rw [ok.low x s hx.le, weight01, ok.low l 0 le_rfl, ok.low l 1 le_rfl]
      ring
    · rfl
  have hi : partial01 f (l+n) a = 2*f a := by
    have hh : weight01 f (l+n) = 0 := by
      rw [weight01, ok.high _ 0 le_rfl, ok.high _ 1 le_rfl, add_zero]
    rcases a with _ | ⟨x,s⟩
    · rw [partial01, hh, sub_zero]
    rw [partial01, hh, sub_zero]
    split
    · rfl
    · rename_i hx
      rw [ok.high x s (le_of_not_gt hx), mul_zero]
  rw [lo, zero_add, hi] at h
  exact h

end EdenForty
#print axioms EdenForty.reconstruct01
