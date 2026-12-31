import Q7RawDefs

/-! Exact row layout requested by the projection verifier. Each row has 69
256-bit lanes with a 2^95 offset. The k-th lane corresponds to y=k-29. -/
namespace EdenQuad.Raw
open Paid Finset
set_option autoImplicit false
set_option maxRecDepth 24000
set_option maxHeartbeats 220000
set_option exponentiation.threshold 350000

def tag (k : ℕ) : Fin 4 := ⟨k%4,by omega⟩

def inputX (d i : ℕ) : ℤ := ((i/4:ℕ):ℤ)-d-29

def digit (k w : ℕ) : ℕ := (w >>> (256*k)) % 2^256

def repr (width n : ℕ) (f : ℕ → ℕ) : ℕ :=
  ∑ k ∈ range n, f k * 2^(width*k)

theorem repr_join (w a b : ℕ) (f : ℕ → ℕ) :
    repr w (a+b) f = repr w a f + 2^(w*a)*repr w b (fun k ↦ f (a+k)) := by
  rw [repr,sum_range_add,repr,repr,mul_sum]
  apply congrArg (_ + ·)
  apply sum_congr rfl
  intro k _
  rw [Nat.mul_add,pow_add]
  ring

theorem repr_head (w n : ℕ) (f : ℕ → ℕ) :
    repr w (n+1) f = f 0 + 2^w*repr w n (fun j ↦ f (j+1)) := by
  rw [Nat.add_comm,repr_join]
  simp only [repr,sum_range_one,Nat.mul_zero,pow_zero,Nat.mul_one,Nat.add_comm 1]

theorem repr_bound (w n : ℕ) (f : ℕ → ℕ) (h : ∀ k<n, f k < 2^w) :
    repr w n f < 2^(w*n) := by
  induction n with
  | zero => simp [repr]
  | succ n ih =>
    rw [repr,sum_range_succ,Nat.mul_succ,pow_add]
    have a := ih (fun k hk ↦ h k (by omega))
    have b := Nat.mul_le_mul_right (2^(w*n)) (Nat.succ_le_of_lt (h n (by omega)))
    unfold repr at a
    rw [Nat.succ_mul,mul_comm (2^w)] at b
    omega

theorem repr_digit (n : ℕ) (f : ℕ → ℕ) (h : ∀ k<n, f k < 2^256)
    (k : ℕ) (hk : k<n) : digit k (repr 256 n f) = f k := by
  suffices aux : ∀ (a b : ℕ) (g : ℕ → ℕ),
      (∀ t<b, g t < 2^256) → a<b → digit a (repr 256 b g) = g a from aux k n f h hk
  intro a
  induction a with
  | zero =>
    intro b g hg len
    cases b with
    | zero => omega
    | succ b =>
      rw [repr_head,digit,Nat.mul_zero,Nat.shiftRight_zero,Nat.add_mul_mod_self_left,
        Nat.mod_eq_of_lt (hg 0 len)]
  | succ a ih =>
    intro b g hg len
    cases b with
    | zero => omega
    | succ b =>
      rw [repr_head,digit,Nat.shiftRight_eq_div_pow,Nat.mul_succ,pow_add,
        mul_comm (2^(256*a)),← Nat.div_div_eq_div_mul,Nat.add_mul_div_left _ _ (by decide),
        Nat.div_eq_of_lt (hg 0 (by omega)),zero_add]
      have step := ih b (fun t ↦ g (t+1)) (fun t ht ↦ hg _ (by omega)) (by omega)
      rw [digit,Nat.shiftRight_eq_div_pow] at step
      exact step

end EdenQuad.Raw
#print axioms EdenQuad.Raw.repr_bound
#print axioms EdenQuad.Raw.repr_digit
