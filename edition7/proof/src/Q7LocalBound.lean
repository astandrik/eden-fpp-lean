import Q7Focused
import Q7GapSides
import Q7Reduction
import Q7WalletBound

/-! Convert the finite family of admissible contact windows into a payment
bound on every extended word. The gap allowance is allocated exactly once. -/
noncomputable section
namespace EdenQuad.Concrete
open Clip Paid Cash GridFee Gain
set_option autoImplicit false
set_option maxHeartbeats 6500000
set_option maxRecDepth 22000

theorem fee_pos : 0 ≤ Final.actualFee := by norm_num [Final.actualFee,GridFee.fee]

theorem ordered (test : Windows) {d : ℤ} {m n : ℕ} {l r : Option Row} {a b : Atm}
    (hd : 0 ≤ d) (sorted : d=0 → m≤n)
    (ok : PairOK ⟨-d,m⟩ ⟨0,n⟩ l r a b) (left : Regular l a) (right : Regular r b) :
    pairValue G join01 edge01 ⟨-d,m⟩ ⟨0,n⟩ l r a b ≤
      eps + Final.actualFee * Clip.bill ⟨-d,m⟩ ⟨0,n⟩ l r a b := by
  by_cases high : 16 ≤ d
  · have moved : PairOK Gap.dense ⟨0,n⟩ l r a b := gap_dense (by norm_num : (0:ℤ)<16) high ok
    have bound := Gap.bill_le (i:=⟨-d,m⟩) (by dsimp only;omega) rfl right ok moved
    have inside := Clip.central test 16 0 n (by norm_num) le_rfl
      (by intro;omega) (fun _ ↦ rfl) moved left right
    have outer := pairValue16 (i:=⟨-d,m⟩) (j:=⟨0,n⟩) (by dsimp only;omega) rfl l r a b
    refine (outer.trans inside).trans ?_
    rw [Final.actualFee,mul_comm (1+(1:ℝ)/10000),mul_assoc]
    exact add_le_add le_rfl (mul_le_mul_of_nonneg_left bound (by norm_num [GridFee.fee]))
  refine (Clip.central test d m n hd (by omega) sorted (by omega) ok left right).trans ?_
  exact add_le_add le_rfl (mul_le_mul_of_nonneg_right
    (by norm_num [Final.actualFee,GridFee.fee]) (bill_nonneg _ _ _ _ _ _))

theorem protected_pair (test : Windows) {d : ℤ} {m n : ℕ} {l r : Option Row} {a b : Atm}
    (hd : 0 ≤ d) (sorted : d=0 → m≤n)
    (ok : PairOK ⟨-d,m⟩ ⟨0,n⟩ l r a b) :
    pairValue G join01 edge01 ⟨-d,m⟩ ⟨0,n⟩ l r a b ≤
      eps + Final.actualFee * Clip.bill ⟨-d,m⟩ ⟨0,n⟩ l r a b := by
  obtain ⟨l',a',u,p,e,h⟩ := normalized ok
  obtain ⟨r',b',v,q,w,k⟩ := normalized (pair_flip p)
  rw [e,pairValue_flip,w,pairValue_flip]
  rw [bill_flip,bill_flip ⟨0,n⟩] at k
  exact (ordered test hd sorted (pair_flip q) u v).trans
    (add_le_add le_rfl (mul_le_mul_of_nonneg_left (k.trans h) fee_pos))

theorem local_bound (test : Windows) :
    Wallet.Local G join01 edge01 charge eps Final.actualFee := by
  have dir (i j : Row) (l r : Option Row) (a b : Atm) (ok : PairOK i j l r a b)
      (hi : i.h ≤ j.h) (hm : i.h = j.h → i.m ≤ j.m) :
      pairValue G join01 edge01 i j l r a b ≤ eps + Final.actualFee * Clip.bill i j l r a b := by
    have move := pair_shift (-j.h) ok
    rw [← pairValue_shift (-j.h),← bill_shift (-j.h)]
    rw [shift_relative,shift_origin] at move ⊢
    exact protected_pair test (by omega) (by omega) move
  intro i j l r a b ok
  by_cases hi : i.h < j.h ∨ (i.h=j.h ∧ i.m≤j.m)
  · exact dir i j _ _ _ _ ok (by omega) (by omega)
  change _ ≤ eps + Final.actualFee * Clip.bill i j l r a b
  rw [pairValue_flip,bill_flip]
  exact dir j i _ _ _ _ (pair_flip ok) (by omega) (by omega)

theorem budget_of (test : Windows) (lag : Wallet.Lag G charge corr)
    (T : ℕ) (ht : 0 < T) (f : Field) (ok : Admissible T f) :
    Total G join01 edge01 T f ≤ Wallet.quote (2*T) eps Final.actualFee :=
  Wallet.bound growth floor_support (profit false) (profit true)
    (fun _ ↦ rfl) (fun _ ↦ rfl) charge_nonneg lag (local_bound test) fee_pos ht ok

theorem target_of (test : Windows) (lag : Wallet.Lag G charge corr) :
    (40169095996119:ℝ)/10^14 ≤ EdenAxis.mu :=
  Final.reduction (budget_of test lag _ (Nat.succ_pos _))

end EdenQuad.Concrete
#check EdenQuad.Concrete.budget_of
#check EdenQuad.Concrete.target_of
#print axioms EdenQuad.Concrete.local_bound
#print axioms EdenQuad.Concrete.budget_of
#print axioms EdenQuad.Concrete.target_of
