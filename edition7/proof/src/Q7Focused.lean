import Q7Plateau
import Q7Windows

/-! Every exterior seen by a pair in the central window is covered by a
tested profile, or it makes the raw contact vanish. -/
noncomputable section
namespace EdenQuad.Clip
open Paid Cash Gain GridFee
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 17000

variable {i j : Row} {l r : Option Row} {a b : Atm}

def Focus (i : Row) (l : Option Row) (a : Atm) : Prop :=
  ∃ (z d : ℤ) (u : ℕ) (t : Fin 4), Anchored i z d u ∧ l=wall z d u ∧ a=atom z d t

theorem pivot_focus (hi : i.h ≤ 0) (a : Atm) :
    Focus i (some (pivot i)) (low i a) := by
  refine ⟨i.h-38,0,0,pick a,⟨le_rfl,by omega,by norm_num,by norm_num,by decide,by omega⟩,?_,?_⟩
  · simp [pivot,wall]
  · simp [low,atom]

theorem large (hi : i.h ≤ 0) (hj : j.h ≤ 0) (s : Row) (p : Pt)
    (big : 53 < max s.h p.1) :
    pairValue G join01 edge01 i j (some s) r (some p) b = 0 := by
  change act (G s (some p)) (fun x ↦ pass G r b (contact G join01 edge01 i j x)) = 0
  refine (act_congr (G s (some p)) (g:=fun _ ↦ 0) ?_).trans (act_const growth s _ 0)
  intro q hq
  have min : max s.h p.1 - 14 ≤ q.2.1 := by
    by_cases high : s.h+12 < p.1
    · have := high_level s p.1 p.2 high q hq
      omega
    have := min_level s _ _ hq
    omega
  rw [← pass_const r b 0]
  apply pass_eq
  intro y
  exact contact_first_high i j q.2.1 q.2.2 y (by omega)

theorem focus (hi : i.h ≤ 0) (hj : j.h ≤ 0) (sep : i.h ≤ j.h+16)
    (ok : PairOK i j l r a b) (reg : Regular l a) :
    pairValue G join01 edge01 i j l r a b = 0 ∨
      ∃ l' a', Focus i l' a' ∧ Moved i j r b l a l' a' := by
  rcases l with _ | s
  · have nil : a=none := reg
    subst a
    exact Or.inr ⟨_,_,pivot_focus hi none,
      pivot_move (by simp [sunken]) (Or.inl rfl) sep ok⟩
  obtain ⟨p,rfl,h⟩ := reg
  by_cases huge : 53 < max s.h p.1
  · exact Or.inl (large hi hj _ _ huge)
  by_cases lo : max s.h p.1 < i.h-38
  · have h0 : sunken i (some s) (some p) := by
      refine ⟨by simp,?_,?_⟩
      · rintro t eq
        cases Option.some.inj eq
        omega
      · rintro q eq
        cases Option.some.inj eq
        omega
    have early : Slope.Earlier (some p) (i.h-38) (pick (some p)) :=
      Or.inr ⟨p.1,rfl,by omega⟩
    exact Or.inr ⟨_,_,pivot_focus hi (some p),pivot_move h0 early sep ok⟩
  have w : Focus i (some s) (some p) := by
    refine ⟨max s.h p.1,p.1-s.h,s.m,p.2,
      ⟨by omega,by omega,h.1,h.2.1,ok.lSide.1,h.2.2⟩,?_,?_⟩
    · rw [wall,show max s.h p.1 - max (p.1-s.h) 0=s.h by omega]
    · rw [atom,show max s.h p.1+min (p.1-s.h) 0=p.1 by omega]
  exact Or.inr ⟨_,_,w,ok,rfl,le_rfl⟩

theorem free_cost (i j : Row) (l r : Option Row) (a b : Atm) :
    0 ≤ eps + fee * bill i j l r a b :=
  add_nonneg (by norm_num [eps]) (mul_nonneg (by norm_num [fee]) (bill_nonneg _ _ _ _ _ _))

theorem central (test : Windows) (d : ℤ) (m n : ℕ)
    (hd : 0 ≤ d) (hi : d ≤ 16) (sorted : d=0 → m≤n) (top : d=16 → m=0)
    (ok : PairOK ⟨-d,m⟩ ⟨0,n⟩ l r a b) (left : Regular l a) (right : Regular r b) :
    pairValue G join01 edge01 ⟨-d,m⟩ ⟨0,n⟩ l r a b ≤
      eps + fee * bill ⟨-d,m⟩ ⟨0,n⟩ l r a b := by
  let i : Row := ⟨-d,m⟩
  let j : Row := ⟨0,n⟩
  have li : i.h ≤ 0 := by simp [i,hd]
  have lj : j.h ≤ 0 := le_rfl
  have s : i.h ≤ j.h+16 := by dsimp [i,j]; omega
  have t : j.h ≤ i.h+16 := by dsimp [i,j]; omega
  rcases focus li lj s ok left with e|⟨l',a',f,p,h,z⟩
  · rw [e];exact free_cost _ _ _ _ _ _
  have e1 := pairValue_flip j i r l' b a'
  rcases focus lj li t (pair_flip p) right with e|⟨r',b',g,q,k,y⟩
  · rw [h,← e1,e];exact free_cost _ _ _ _ _ _
  have w : pairValue G join01 edge01 i j l' r' a' b' ≤ eps + fee * bill i j l' r' a' b' := by
    obtain ⟨x,e,u,s0,h0,rfl,rfl⟩ := f
    obtain ⟨x',e',u',s1,h1,rfl,rfl⟩ := g
    exact test d m n hd hi ok.left ok.right sorted top _ _ _ _ _ _ _ _ h0 h1 (pair_flip q)
  rw [h,← e1,k,pairValue_flip j i]
  rw [bill_flip j i,bill_flip j i] at y
  exact w.trans (add_le_add le_rfl (mul_le_mul_of_nonneg_left (y.trans z) (by norm_num [fee])))

end EdenQuad.Clip
#print axioms EdenQuad.Clip.focus
#print axioms EdenQuad.Clip.central
