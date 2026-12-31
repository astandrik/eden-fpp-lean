import Q7TiltSigns
import Q7LocalBound

/-! Propagate the smaller fee through the unchanged exterior substitutions,
large-gap comparison and global payment count. Adapted from the unweighted
general comparisons in Q7Focused and Q7LocalBound. -/
noncomputable section
namespace EdenQuad.Tilt
open Clip Paid Cash GridFee Gain
set_option autoImplicit false
set_option maxHeartbeats 6500000
set_option maxRecDepth 22000

def rebated : ℝ := Tilt.fee * (1+1/10000)

theorem fee_nonneg : 0 ≤ Tilt.fee := by norm_num [Tilt.fee]

variable {l r : Option Row} {a b : Atm}

theorem free_cost (i j : Row) (l r : Option Row) (a b : Atm) :
    0 ≤ eps + Tilt.fee * Clip.bill i j l r a b :=
  add_nonneg (by norm_num [eps]) (mul_nonneg fee_nonneg (bill_nonneg _ _ _ _ _ _))

theorem central (test : Tilt.Windows) (d : ℤ) (m n : ℕ)
    (hd : 0 ≤ d) (hi : d ≤ 16) (sorted : d=0 → m≤n) (top : d=16 → m=0)
    (ok : PairOK ⟨-d,m⟩ ⟨0,n⟩ l r a b) (left : Regular l a) (right : Regular r b) :
    pairValue G join01 edge01 ⟨-d,m⟩ ⟨0,n⟩ l r a b ≤
      eps + Tilt.fee * Clip.bill ⟨-d,m⟩ ⟨0,n⟩ l r a b := by
  let i : Row := ⟨-d,m⟩
  let j : Row := ⟨0,n⟩
  have li : i.h ≤ 0 := by simp [i,hd]
  have lj : j.h ≤ 0 := le_rfl
  have s : i.h ≤ j.h+16 := by dsimp [i,j]; omega
  have t : j.h ≤ i.h+16 := by dsimp [i,j]; omega
  rcases focus li lj s ok left with e|⟨l',a',f,p,h,z⟩
  · rw [e];exact Tilt.free_cost _ _ _ _ _ _
  have e1 := pairValue_flip j i r l' b a'
  rcases focus lj li t (pair_flip p) right with e|⟨r',b',g,q,k,y⟩
  · rw [h,← e1,e];exact Tilt.free_cost _ _ _ _ _ _
  have w : pairValue G join01 edge01 i j l' r' a' b' ≤ eps + Tilt.fee * Clip.bill i j l' r' a' b' := by
    obtain ⟨x,e,u,s0,h0,rfl,rfl⟩ := f
    obtain ⟨x',e',u',s1,h1,rfl,rfl⟩ := g
    exact test d m n hd hi ok.left ok.right sorted top _ _ _ _ _ _ _ _ h0 h1 (pair_flip q)
  rw [h,← e1,k,pairValue_flip j i]
  rw [bill_flip j i,bill_flip j i] at y
  exact w.trans (add_le_add le_rfl (mul_le_mul_of_nonneg_left (y.trans z) fee_nonneg))

theorem fee_pos : 0 ≤ rebated := by norm_num [rebated,Tilt.fee]

theorem ordered (test : Tilt.Windows) {d : ℤ} {m n : ℕ} {l r : Option Row} {a b : Atm}
    (hd : 0 ≤ d) (sorted : d=0 → m≤n)
    (ok : PairOK ⟨-d,m⟩ ⟨0,n⟩ l r a b) (left : Regular l a) (right : Regular r b) :
    pairValue G join01 edge01 ⟨-d,m⟩ ⟨0,n⟩ l r a b ≤
      eps + rebated * Clip.bill ⟨-d,m⟩ ⟨0,n⟩ l r a b := by
  by_cases high : 16 ≤ d
  · have moved : PairOK Gap.dense ⟨0,n⟩ l r a b := gap_dense (by norm_num : (0:ℤ)<16) high ok
    have bound := Gap.bill_le (i:=⟨-d,m⟩) (by dsimp only;omega) rfl right ok moved
    have inside := Tilt.central test 16 0 n (by norm_num) le_rfl
      (by intro;omega) (fun _ ↦ rfl) moved left right
    have outer := pairValue16 (i:=⟨-d,m⟩) (j:=⟨0,n⟩) (by dsimp only;omega) rfl l r a b
    refine (outer.trans inside).trans ?_
    rw [show rebated = Tilt.fee * (1+1/10000) by
      rfl,mul_assoc]
    exact add_le_add le_rfl (mul_le_mul_of_nonneg_left bound fee_nonneg)
  refine (Tilt.central test d m n hd (by omega) sorted (by omega) ok left right).trans ?_
  exact add_le_add le_rfl (mul_le_mul_of_nonneg_right
    (by norm_num [rebated,Tilt.fee]) (bill_nonneg _ _ _ _ _ _))

theorem protected_pair (test : Tilt.Windows) {d : ℤ} {m n : ℕ} {l r : Option Row} {a b : Atm}
    (hd : 0 ≤ d) (sorted : d=0 → m≤n)
    (ok : PairOK ⟨-d,m⟩ ⟨0,n⟩ l r a b) :
    pairValue G join01 edge01 ⟨-d,m⟩ ⟨0,n⟩ l r a b ≤
      eps + rebated * Clip.bill ⟨-d,m⟩ ⟨0,n⟩ l r a b := by
  obtain ⟨l',a',u,p,e,h⟩ := normalized ok
  obtain ⟨r',b',v,q,w,k⟩ := normalized (pair_flip p)
  rw [e,pairValue_flip,w,pairValue_flip]
  rw [bill_flip,bill_flip ⟨0,n⟩] at k
  exact (ordered test hd sorted (pair_flip q) u v).trans
    (add_le_add le_rfl (mul_le_mul_of_nonneg_left (k.trans h) fee_pos))

theorem local_bound (test : Tilt.Windows) :
    Wallet.Local G join01 edge01 charge eps rebated := by
  have dir (i j : Row) (l r : Option Row) (a b : Atm) (ok : PairOK i j l r a b)
      (hi : i.h ≤ j.h) (hm : i.h = j.h → i.m ≤ j.m) :
      pairValue G join01 edge01 i j l r a b ≤ eps + rebated * Clip.bill i j l r a b := by
    have move := pair_shift (-j.h) ok
    rw [← pairValue_shift (-j.h),← bill_shift (-j.h)]
    rw [shift_relative,shift_origin] at move ⊢
    exact protected_pair test (by omega) (by omega) move
  intro i j l r a b ok
  by_cases hi : i.h < j.h ∨ (i.h=j.h ∧ i.m≤j.m)
  · exact dir i j _ _ _ _ ok (by omega) (by omega)
  change _ ≤ eps + rebated * Clip.bill i j l r a b
  rw [pairValue_flip,bill_flip]
  exact dir j i _ _ _ _ (pair_flip ok) (by omega) (by omega)


/-- The new triple prices must be checked in all windows. -/
theorem budget_of (test : ∀ d m n : ℕ, Raw.central d m n → GridFee.Size d m n) (tri : Tri.Tests Tilt.profit Tilt.tilt) (lag : Wallet.Lag G charge corr)
    (T : ℕ) (ht : 0 < T) (f : Field) (ok : Admissible T f) :
    Total G join01 edge01 T f ≤ Wallet.quote (2*T) GridFee.eps rebated :=
  Wallet.bound growth floor_support (Cash.profit false) (Cash.profit true)
    (fun _ ↦ rfl) (fun _ ↦ rfl) charge_nonneg lag (local_bound (Tilt.checked test tri)) fee_pos ht ok

end EdenQuad.Tilt
#check EdenQuad.Tilt.budget_of
#print axioms EdenQuad.Tilt.central
#print axioms EdenQuad.Tilt.ordered
#print axioms EdenQuad.Tilt.protected_pair
#print axioms EdenQuad.Tilt.local_bound
#print axioms EdenQuad.Tilt.budget_of
