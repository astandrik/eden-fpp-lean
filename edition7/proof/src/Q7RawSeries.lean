import Q7RawSlice

/-! Read three equally spaced 23-place columns as a single exact 69-place
256-bit row. Numerical search proposes nothing about the signs. -/
namespace EdenQuad.Raw
open Paid Finset
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 5000000
set_option exponentiation.threshold 300000

def tripleRow (d m n : ℕ) (x : ℤ) (s t : Fin 4) (j : Fin 3) :=
  wide 23 (fun k ↦ atRow d m n x s t (3*k+j.val))

def close (u : ℤ) : ℤ :=
  takeHigh 23 (biasWord 23 u) - 2^95 * (rep 23:ℤ)

def small (u : ℤ) := clear 23 (biasWord 23 u)

def combine (f : Fin 3 → ℤ) :=
  close (f 0) + 2^256*close (f 1) + 2^512*close (f 2)

def accepts (f : Fin 3 → ℤ) : Bool := small (f 0) && small (f 1) && small (f 2)

theorem join_columns (n : ℕ) (f : ℕ → ℤ) :
    series (3*n) f =
    wide n (fun k ↦ f (3*k)) + 2^256 * wide n (fun k ↦ f (3*k+1)) +
      2^512 * wide n (fun k ↦ f (3*k+2)) := by
  induction n with
  | zero => simp [series,wide]
  | succ n ih =>
    unfold series wide at ih ⊢
    rw [Nat.mul_succ,show 3*n+3=3*n+1+1+1 by omega,sum_range_succ,
      sum_range_succ,sum_range_succ,ih,sum_range_succ,sum_range_succ,sum_range_succ]
    rw [show 256*(3*n+1+1)=768*n+512 by omega,
      show 256*(3*n+1)=768*n+256 by omega,show 256*(3*n)=768*n by omega,
      pow_add,pow_add]
    ring

theorem packed_value {d m n : ℕ} {x : ℤ} {s t : Fin 4}
    (hd : d ≤ 16) (hx : window d x)
    (h : accepts (tripleRow d m n x s t) = true) :
    combine (tripleRow d m n x s t) = intended d m n x s t ∧
    ∀ k < 69, |atCap d m n x s t k| ≤ 2^95 := by
  have ok (j : Fin 3) : small (tripleRow d m n x s t j) = true := by
    rw [accepts,Bool.and_eq_true,Bool.and_eq_true] at h
    fin_cases j
    · exact h.1.1
    · exact h.1.2
    · exact h.2
  have read (j : Fin 3) :
      (∀ k<23, |atCap d m n x s t (3*k+j.val)| ≤ 2^95) ∧
        close (tripleRow d m n x s t j) =
          wide 23 (fun k ↦ atCap d m n x s t (3*k+j.val)) :=
    rounded_word 23 _ (fun k hk ↦ raw_bound d m n x s t hd hx (3*k+j.val) (by omega)) (ok j)
  constructor
  · rw [combine,(read _).2,(read _).2,(read _).2]
    exact (join_columns 23 (atCap d m n x s t)).symm
  · intro k hk
    let j : Fin 3 := ⟨k%3,by omega⟩
    have key : 3*(k/3)+j.val=k := by unfold j; dsimp only; omega
    simpa only [key] using (read j).1 (k/3) (by omega)

end EdenQuad.Raw
#print axioms EdenQuad.Raw.join_columns
#print axioms EdenQuad.Raw.packed_value
