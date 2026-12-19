import TriClipCover

/-! A finite list of paired anchors suffices. The first and second exterior
can each be normalized without moving the opposite exterior. -/
noncomputable section
namespace EdenTri.Clip
open Paid
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 5000000

variable {i j : Row} {a b : Atm} {l r : Option Row} {W : Two}
  {ε lam β : ℝ}

def Anchored (i : Row) (z δ : ℤ) (u : ℕ) : Prop :=
  i.h-38 ≤ z ∧ z ≤ 53 ∧ -12 ≤ δ ∧ δ ≤ 13 ∧ u ≤ 2 ∧ (δ=13 → u=0)

def wall (z δ : ℤ) (u : ℕ) : Option Row := some ⟨z-max δ 0,u⟩

def atom (z δ : ℤ) (s : Fin 4) : Atm := some (z+min δ 0,s)

theorem focused_anchor (h : Focus i l a) (s : SideOK i l a) :
    ∃ (z δ : ℤ) (u : ℕ) (t : Fin 4),
      Anchored i z δ u ∧ l = wall z δ u ∧ a = atom z δ t := by
  obtain ⟨f,x,t,e,u,w,lo,hi⟩ := h
  subst l a
  refine ⟨max f.h x,x-f.h,f.m,t,⟨lo,hi,w.1,w.2.1,s.1,w.2.2⟩,?_,?_⟩
  · rw [wall,show max f.h x - max (x-f.h) 0 = f.h by omega]
  · rw [atom,show max f.h x + min (x-f.h) 0 = x by omega]

def PairWindow (W : Two) (ε lam : ℝ) (d : ℤ) (m n : ℕ) : Prop :=
  ∀ (z δ : ℤ) (u : ℕ) (s : Fin 4) (z' δ' : ℤ) (v : ℕ) (t : Fin 4),
    Anchored ⟨-d,m⟩ z δ u → Anchored ⟨0,n⟩ z' δ' v →
    PairOK ⟨-d,m⟩ ⟨0,n⟩ (wall z δ u) (wall z' δ' v) (atom z δ s) (atom z' δ' t) →
    pairValue G join01 edge01 ⟨-d,m⟩ ⟨0,n⟩ (wall z δ u) (wall z' δ' v)
      (atom z δ s) (atom z' δ' t) ≤
      ε + lam * allowance G W ⟨-d,m⟩ ⟨0,n⟩ (wall z δ u) (wall z' δ' v)
        (atom z δ s) (atom z' δ' t)

def SafeZero (W : Two) (ε lam : ℝ) : Prop :=
  ∀ i j l r a b, PairOK i j l r a b → 0 ≤ ε + lam * allowance G W i j l r a b

theorem affordable (hl : 0 ≤ lam) (hb : 6*lam*β ≤ ε)
    (low : ∀ i j l r a b, PairOK i j l r a b →
      -(6*β) ≤ allowance G W i j l r a b) :
    SafeZero W ε lam := by
  intro i j l r a b ok
  have h := mul_le_mul_of_nonneg_left (low i j l r a b ok) hl
  linarith only [hb,h]

theorem both_focus (hi : i.h ≤ 0) (hj : j.h ≤ 0)
    (mono : FirstMono W) (hl : 0 ≤ lam) (zero : SafeZero W ε lam)
    (test : ∀ l r a b, PairOK i j l r a b → Focus i l a → Focus j r b →
      pairValue G join01 edge01 i j l r a b ≤ ε + lam * allowance G W i j l r a b)
    (ok : PairOK i j l r a b) :
    pairValue G join01 edge01 i j l r a b ≤ ε + lam * allowance G W i j l r a b := by
  rcases focus_side hi hj ok.lSide r b with e|⟨l',a',p,h⟩
  · rw [e]
    exact zero _ _ _ _ _ _ ok
  rcases focus_side hj hi ok.rSide l a with e|⟨r',b',q,k⟩
  · rw [pairValue_flip,e]
    exact zero _ _ _ _ _ _ ok
  have result := test l' r' a' b' (pair_flip (q.pair (pair_flip (p.pair ok)))) h k
  have gain : allowance G W i j l' r' a' b' ≤ allowance G W i j l r a b := by
    have m := q.allowance mono i l' a'
    rw [allowance_flip W j i,allowance_flip W j i] at m
    exact m.trans (p.allowance mono j r b)
  rw [p.same_value,pairValue_flip,q.same_value,pairValue_flip]
  exact result.trans (add_le_add_right (mul_le_mul_of_nonneg_left gain hl) _)

theorem pair_in_window {d : ℤ} {m n : ℕ} (hd : 0 ≤ d) (mono : FirstMono W)
    (hl : 0 ≤ lam) (zero : SafeZero W ε lam) (test : PairWindow W ε lam d m n) :
    PairAt W ε lam d m n := by
  intro l r a b ok
  apply both_focus (by change -d ≤ 0; omega) le_rfl mono hl zero _ ok
  intro l r a b h x y
  obtain ⟨z,δ,u,s,p,rfl,rfl⟩ := focused_anchor x h.lSide
  obtain ⟨z',δ',v,t,q,rfl,rfl⟩ := focused_anchor y h.rSide
  exact test _ _ _ _ _ _ _ _ p q h

theorem pair_from_window (shifted : ShiftProfit W) (mono : FirstMono W)
    (low : ∀ i j l r a b, PairOK i j l r a b →
      -(6*β) ≤ allowance G W i j l r a b)
    (hl : 0 ≤ lam) (hb : 6*lam*β ≤ ε)
    (test : ∀ (d : ℤ) (m n : ℕ), 0 ≤ d → d ≤ 16 → m ≤ 2 → n ≤ 2 →
      (d=0 → m≤n) → (d=16 → m=0) → PairWindow W ε lam d m n) :
    PairTests G join01 W edge01 ε lam := by
  apply pair_through16 shifted
  intro d m n a b c e f g
  exact pair_in_window a mono hl (affordable hl hb low) (test d m n a b c e f g)

end EdenTri.Clip
#check EdenTri.Clip.pair_from_window
#print axioms EdenTri.Clip.focused_anchor
#print axioms EdenTri.Clip.both_focus
#print axioms EdenTri.Clip.pair_from_window
