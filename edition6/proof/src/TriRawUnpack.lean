import TriRawRecenter

namespace EdenTri.Raw
open Finset
set_option autoImplicit false
set_option maxRecDepth 24000
set_option maxHeartbeats 3000000
set_option exponentiation.threshold 350000

theorem repeat_eq (n a : ℕ) : repeatLane n a = repr 160 n (fun _ ↦ a) := by
  induction n with
  | zero =>
    rw [show repeatLane 0 a = 0 from rfl,repr,sum_range_zero]
  | succ n ih =>
    have next : repeatLane (n+1) a = a + (repeatLane n a <<< 160) := by rfl
    rw [next,ih,repr_head,Nat.shiftLeft_eq,mul_comm]

theorem unpack_repr (n w : ℕ) (h : w < 2^(160*n)) :
    w = repr 160 n (fun k ↦ digit k w) := by
  induction n generalizing w with
  | zero => simp [repr]; simpa using h
  | succ n ih =>
    have sub : w/2^160 < 2^(160*n) := by
      rw [Nat.div_lt_iff_lt_mul (by decide),← pow_add,← Nat.mul_succ]
      exact h
    have e : (fun j ↦ digit (j+1) w) = (fun j ↦ digit j (w/2^160)) := by
      funext j
      simp only [digit,Nat.shiftRight_eq_div_pow,Nat.div_div_eq_div_mul,← pow_add]
      rw [Nat.mul_succ,Nat.add_comm]
    rw [repr_head,e,← ih _ sub]
    rw [digit,Nat.mul_zero,Nat.shiftRight_zero]
    exact (Nat.mod_add_div w (2^160)).symm

theorem check_generic (n x y : ℕ)
    (mask : (x &&& repr 160 n (fun _ ↦ 2^62-1))=x)
    (sum : x + repr 160 n (fun _ ↦ 2^66-2^61)=y) :
    x < 2^(160*n) ∧ ∀ k<n, digit k x < 2^62 ∧ digit k y = digit k x + (2^66-2^61) := by
  have width : ∀ _k<n, (2:ℕ)^62-1 < 2^160 := fun _ _ ↦ by decide
  have bound : x < 2^(160*n) :=
    mask.symm.trans_lt (Nat.and_le_right.trans_lt (repr_bound 160 n (fun _ ↦ 2^62-1) width))
  have good (k : ℕ) (hk : k<n) : digit k x < 2^62 := by
    have eq := congrArg (digit k) mask
    have result : digit k x ≤ 2^62-1 := by
      rw [← eq]
      rw [digit]
      rw [Nat.shiftRight_and_distrib,Nat.and_mod_two_pow]
      exact Nat.and_le_right.trans_eq (repr_digit n (fun _ ↦ 2^62-1) width _ hk)
    omega
  have joined : y = repr 160 n (fun j ↦ digit j x + (2^66-2^61)) := by
    conv_lhs => rw [← sum,unpack_repr n x bound]
    simp only [repr,add_mul,Finset.sum_add_distrib]
  refine ⟨bound,?_⟩
  intro k hk
  refine ⟨good _ hk,?_⟩
  conv_lhs => rw [joined]
  exact repr_digit n (fun j ↦ digit j x+(2^66-2^61)) (fun j hj ↦ by have := good _ hj; omega) k hk

theorem check_digits (x y : ℕ) (pass : fitWord x y = true) :
    x < 2^(160*69) ∧ ∀ k<69, digit k x < 2^62 ∧ digit k y = digit k x + (2^66-2^61) := by
  simp only [fitWord,Bool.and_eq_true,beq_iff_eq,repeat_eq] at pass
  exact check_generic 69 x y pass.1 pass.2

end EdenTri.Raw
#print axioms EdenTri.Raw.check_digits
