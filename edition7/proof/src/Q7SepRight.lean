import Q7SepDual
import Q7SSeal

/-! Every even and odd column test refers to the original fitted list, in its original order. -/
noncomputable section
namespace EdenQuad.GridFee
open Paid Gain Cash
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 7000000
set_option exponentiation.threshold 30000000

open EdenSeven (Tree Chart)
theorem twin_at {xs : List Atlas} {u : Tree} {d mask k : ℕ} {b : Chart}
    (valid : EdenSeven.guard u = true) (endpt : k+xs.length ≤ cols d)
    (h : EdenSeven.twin u b d mask k xs = true)
    (i : ℕ) (hi : i < xs.length) :
    ∃ w : ℤ, Matches w (2^111) (applied u d (k+i)) ∧ EdenSeven.lit b mask w xs[i] = true := by
  cases xs with
  | nil => simp at hi
  | cons x ys =>
    cases ys with
    | nil => simp [EdenSeven.twin] at h
    | cons y ys =>
      simp only [List.length_cons] at endpt
      rw [EdenSeven.twin,Bool.and_eq_true] at h
      have v := twin_ok (d:=d) (i:=k) (by omega) valid
      have both := Bool.and_eq_true_iff.mp h.1
      cases i with
      | zero => exact ⟨_,v.1,both.1⟩
      | succ i =>
        cases i with
        | zero => exact ⟨_,v.2,both.2⟩
        | succ j =>
          have hj : j < ys.length := by simp only [List.length_cons] at hi;omega
          obtain ⟨w,a,p⟩ := twin_at valid (by omega) h.2 j hj
          rw [show k+j.succ.succ=k+2+j by omega]
          exact ⟨w,a,p⟩
termination_by xs.length

variable {d m n i t mask p : ℕ} {u : Tree} {z : ℤ} {b : Chart} {xs : List Atlas}
theorem lit_column (cert : Ledger b) (fit : Raw.Fitted d m n xs)
    (valid : EdenSeven.guard u = true) (h : EdenSeven.twin u b d mask 0 xs = true)
    (ht : t < 416) (lo : -54 ≤ z) (hi : z ≤ 53) (mark : Marks mask t z)
    (i : ℕ) (k : i < cols d) :
    project d m n i t z ≤ K * (E + mix (flat d 0 u) t z (fun r ↦ r.col i)) := by
  have len : xs.length = cols d := fit.length
  have j : i < xs.length := by omega
  obtain ⟨w,r,s⟩ := twin_at valid (by omega) h i j
  rw [Nat.zero_add] at r
  have test := (((Matches.uniform E).add r).mul K).sub (measured cert.valid fit j)
  have pass := test.sign (by decide +kernel) s ht lo hi mark
  exact sub_nonneg.mp pass

theorem earned (cert : Ledger b) (fit : Raw.Fitted d m n xs)
    (price : Budget p (right n) (left d m)) (valid : EdenSeven.guard u = true)
    (cost : EdenSeven.under u b p mask = true)
    (h : EdenSeven.twin u b d mask 0 xs = true)
    (ht : t < 416) (lo : -54 ≤ z) (hi : z ≤ 53) (mark : Marks mask t z) :
    onRight d m n (flat d 0 u) t z := by
  have w := paid_right cert price valid cost ht lo hi mark d
  exact ⟨flat_positive d 0 u t z,w.1,w.2,lit_column cert fit valid h ht lo hi mark⟩

def flagL (d m n : ℕ) (g : Bool) :=
  sideMask d m (must (left d m) (right n) (!g))
def flagR (d m n : ℕ) (g : Bool) :=
  sideMask 0 n (must (right n) (left d m) g)

theorem rectangle {g : Bool} {l r : ℕ} (hd : d ≤ 16)
    (cert : Ledger b) (fit : Raw.Fitted d m n xs)
    (le : Budget l (left d m) (right n)) (re : Budget r (right n) (left d m))
    (test : EdenSeven.Complete u b d l r (flagL d m n g) (flagR d m n g) xs) :
    Rectangle d m n g (flat d 0 u) := by
  constructor
  · intro t ht z h
    have a := side_contains hd _ _ _ ht _ h
    exact near_all hd cert le test.near ht a.1 a.2.1 a.2.2 0
  intro t ht z h
  have a := right_contains _ _ _ ht _ h
  exact earned cert fit re test.safe test.payments test.far ht a.1 a.2.1 a.2.2

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.twin_at
#print axioms EdenQuad.GridFee.lit_column
#print axioms EdenQuad.GridFee.rectangle
