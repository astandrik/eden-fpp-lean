import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Push
import Mathlib.Tactic.Ring
import Mathlib.Tactic.SimpRw
noncomputable section
namespace EdenReflection
variable {I : Type} [Fintype I] [DecidableEq I]

def sign (e : I → Bool) (i : I) : ℝ := if e i then 1 else -1

def flipAt (i : I) : Equiv.Perm (I → Bool) where
  toFun e j := if j = i then !(e j) else e j
  invFun e j := if j = i then !(e j) else e j
  left_inv e := by funext j; by_cases h : j=i <;> simp [h]
  right_inv e := by funext j; by_cases h : j=i <;> simp [h]

theorem cancel (i j : I) (h : i ≠ j) :
    ∑ e : I → Bool, sign e i * sign e j = 0 := by
  let f := fun e => sign e i * sign e j
  have neg (e) : f (flipAt i e) = -f e := by
    have a : sign (flipAt i e) i = -sign e i := by
      simp only [sign,flipAt,Equiv.coe_fn_mk]
      cases hi : e i <;> simp
    have b : sign (flipAt i e) j = sign e j := by simp [sign,flipAt,h.symm]
    simp [f,a,b]
  have z := Equiv.sum_comp (flipAt i) f
  simp_rw [neg, Finset.sum_neg_distrib] at z
  change ∑ e, f e = 0
  linarith

def displacement (v : I → ℝ) (e : I → Bool) : ℝ := ∑ i, sign e i * v i

theorem sq_sum (v : I → ℝ) :
    ∑ e, (displacement v e)^2 = (Fintype.card (I → Bool) : ℝ) * ∑ i, (v i)^2 := by
  simp only [displacement, sq, Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.sum_comm]
  rw [Finset.sum_eq_single i]
  · have key (e : I → Bool) : sign e i * v i * (sign e i * v i) = v i * v i := by
      unfold sign
      split <;> ring
    simp [key]
  · intro j _ hij
    have aux (e : I → Bool) :
        sign e j * v j * (sign e i * v i) = sign e i * sign e j * (v i * v j) := by ring
    simp_rw [aux]
    rw [← Finset.sum_mul, cancel i j (Ne.symm hij),zero_mul]
  · simp

theorem absolute_bound (j : ℕ) (H : ℝ) (hn : 0 < j) (hh : 0 ≤ H)
    (v : Fin (j^2) → ℝ) (hv : ∀ i, |v i| ≤ H) :
    ∑ e, |displacement v e| ≤ (Fintype.card (Fin (j^2) → Bool) : ℝ) * (j * H) := by
  let B := (j:ℝ)*H
  let M := (Fintype.card (Fin (j^2) → Bool) : ℝ)
  have ss : ∑ i, (v i)^2 ≤ B^2 := by
    have h := Finset.sum_le_sum (s:=Finset.univ)
      (fun i _ => (sq_le_sq.mpr ((hv i).trans (le_abs_self H))))
    simpa [B,mul_pow] using h
  have bd : ∑ e, (displacement v e)^2 ≤ M * B^2 :=
    (sq_sum v).trans_le (mul_le_mul_of_nonneg_left ss (Nat.cast_nonneg _))
  by_cases z : H=0
  · have hvz : v = 0 := by
      funext i
      simpa [z] using hv i
    simp [z,hvz,displacement]
  have pos : 0 < B := mul_pos (by positivity) (lt_of_le_of_ne hh (Ne.symm z))
  have delta (e) : 2*B*|displacement v e| ≤ (displacement v e)^2 + B^2 := by
    nlinarith [sq_nonneg (|displacement v e|-B), sq_abs (displacement v e)]
  have ds := Finset.sum_le_sum (s:=Finset.univ) (fun e _ => delta e)
  rw [← Finset.mul_sum,Finset.sum_add_distrib,Finset.sum_const,Finset.card_univ,nsmul_eq_mul] at ds
  change 2*B*(∑ e, |displacement v e|) ≤ _ + M * B^2 at ds
  change (∑ e, |displacement v e|) ≤ M * B
  apply le_of_mul_le_mul_left _ (show 0 < 2*B by positivity)
  linarith
end EdenReflection
end
#print axioms EdenReflection.cancel
#print axioms EdenReflection.sq_sum
#print axioms EdenReflection.absolute_bound
