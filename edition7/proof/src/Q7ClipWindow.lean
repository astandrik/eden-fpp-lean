import Q7Quote
import Q7ClipBend
import Q7SlopeCredit

/-! Exterior normalization before reducing a large central gap. No restriction
on the size of that gap is used here. -/
noncomputable section
namespace EdenQuad.Clip
open Paid Cash Gain
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 18000

variable {i j s t : Row} {a b c : Atm} {r l : Option Row}

def Window (s : Row) (x : ℤ) : Prop :=
  -12 ≤ x-s.h ∧ x-s.h ≤ 13 ∧ (x-s.h=13 → s.m=0)

def Regular (l : Option Row) (a : Atm) : Prop :=
  match l with
  | none => a=none
  | some s => ∃ p : Pt, a=some p ∧ Window s p.1

structure Replace (i s : Row) (a c : Atm) : Prop where
  law : G i a = G s c
  rise : a=c ∨ ∃ y r, c=some (y,r) ∧ Slope.Earlier a y r
  side : ∀ j, SideOK j (some i) a → SideOK j (some s) c
  donor : ∀ k, Donor k (some i) a → Donor k (some s) c
  leader : i.h ≤ s.h
  old : adjustment i a = 0
  new : adjustment s c = 0

theorem strong_later {y : ℤ} {u : Fin 4}
    (h : Slope.Earlier a y u) (s0 : Strong i a) : Strong i (some (y,u)) := by
  rcases s0 with hi|⟨⟨v,r⟩,rfl,hp⟩
  · exact Or.inl hi
  rcases h with no|⟨x,hx,lt⟩
  · contradiction
  cases hx
  refine Or.inr ⟨(y,u),rfl,?_⟩
  by_cases m : i.m=3 <;> simp only [m,if_true,if_false] at hp ⊢ <;> omega

theorem low_replacement {x : ℤ} {u : Fin 4} (h : Slope.Earlier a x u)
    (he : x=i.h-12) : Replace i i a (some (x,u)) := by
  refine ⟨?_,Or.inr ⟨x,u,rfl,h⟩,?_,?_,le_rfl,?_,?_⟩
  · rw [G_low i _ _ he.le]
    rcases h with rfl|⟨y,rfl,lo⟩
    · rfl
    exact G_low _ _ _ (by omega)
  · intro j q
    exact ⟨q.1,q.2.imp_left (strong_later h)⟩
  · rintro k ⟨q,e,own,strong⟩
    cases Option.some.inj e
    exact ⟨i,rfl,own,strong_later h strong⟩
  · rcases h with rfl|⟨y,rfl,lo⟩
    · rfl
    simp [adjustment,deduction,cutAmt,show y-i.h≠6 by omega,show ¬7≤y-i.h by omega]
  · simp [adjustment,deduction,cutAmt,show x-i.h≠6 by omega,show ¬7≤x-i.h by omega]

theorem high_replacement {x : ℤ} {u : Fin 4} (hx : i.h+13 ≤ x) :
    Replace i ⟨x-13,0⟩ (some (x,u)) (some (x,u)) := by
  refine ⟨?_,Or.inl rfl,?_,?_,by dsimp only;omega,?_,?_⟩
  · rw [G_high i x u (by omega),G_high ⟨x-13,0⟩ x u (by dsimp only;omega)]
  · exact fun _ _ ↦ ⟨show (0:ℕ) ≤ 3 by decide,Or.inl (Or.inl rfl)⟩
  · rintro k ⟨q,e,own,_⟩
    cases Option.some.inj e
    refine ⟨_,rfl,?_,Or.inl rfl⟩
    simp only [Row.owns] at own ⊢
    omega
  · simp [adjustment,deduction,cutAmt,show x-i.h≠6 by omega,show ¬ x-i.h ≤ 12 by omega]
  · norm_num [adjustment,deduction,cutAmt]

theorem Replace.pair (p : Replace t s a c) (ok : PairOK i j (some t) r a b) :
    PairOK i j (some s) r c b := by
  refine ⟨ok.left,ok.right,p.side _ ok.lSide,ok.rSide,
    fun h ↦ (ok.lNeed h).imp_right (p.donor _),ok.rNeed,
    fun h k e ↦ (ok.common h k e).imp_left (p.donor _),?_,ok.rRear⟩
  intro h le
  obtain ⟨z,e,hz⟩ := ok.lRear h le
  cases Option.some.inj e
  exact ⟨s,rfl,by have := p.leader;omega⟩

theorem Replace.monotone (p : Replace t s a c) (ok : PairOK i j (some t) r a b) :
    bill i j (some s) r c b ≤ bill i j (some t) r a b := by
  have cost (u : Atm) : toll i (some s) c u ≤ toll i (some t) a u := by
    have old : Wallet.outside corr (some t) u a = 0 := by
      simp only [Wallet.outside,corr,p.old,mul_zero]
    have new : Wallet.outside corr (some s) u c = 0 := by
      simp only [Wallet.outside,corr,p.new,mul_zero]
    rw [toll,toll,old,new,add_zero,add_zero]
    rcases p.rise with e|⟨x,r',eq,early⟩
    · rw [e]
    · rw [eq]
      exact Slope.mono early i _
  have h (x : Atm) : strip i j (some s) c x ≤ strip i j (some t) a x := by
    unfold strip
    refine add_le_add (act_mono _ (growth.positive _ _) fun v ↦ cost (some v)) ?_
    simp only [pass,p.law,le_refl]
  apply le_of_add_le_add_right (a:=1)
  rw [bill_formula (p.pair ok),bill_formula ok]
  exact add_le_add (pass_le r b h) (by simp only [pass,p.law,le_refl])

theorem Replace.value (p : Replace t s a c) (i j : Row) (r : Option Row) (b : Atm) :
    pairValue G join01 edge01 i j (some s) r c b =
      pairValue G join01 edge01 i j (some t) r a b := by
  simp only [pairValue,pass,p.law]

def Moved (i j : Row) (r : Option Row) (b : Atm)
    (l : Option Row) (a : Atm) (l' : Option Row) (a' : Atm) : Prop :=
  PairOK i j l' r a' b ∧
  pairValue G join01 edge01 i j l r a b = pairValue G join01 edge01 i j l' r a' b ∧
  bill i j l' r a' b ≤ bill i j l r a b

theorem normalized (ok : PairOK i j l r a b) :
    ∃ l' a', Regular l' a' ∧ Moved i j r b l a l' a' := by
  cases l with
  | none => exact ⟨none,a,ok.lSide,ok,rfl,le_rfl⟩
  | some t =>
    have use (s : Row) (x : ℤ) (u : Fin 4) (e : Replace t s a (some (x,u)))
        (w : Window s x) :
        ∃ l' a', Regular l' a' ∧ Moved i j r b (some t) a l' a' :=
      ⟨some s,some (x,u),⟨_,rfl,w⟩,e.pair ok,(e.value _ _ _ _).symm,e.monotone ok⟩
    rcases a with _|⟨x,u⟩
    · exact use t (t.h-12) 0 (low_replacement (Or.inl rfl) rfl)
        ⟨by omega,by omega,by omega⟩
    by_cases low : x < t.h-12
    · exact use t (t.h-12) u (low_replacement (Or.inr ⟨x,rfl,low⟩) rfl)
        ⟨by omega,by omega,by omega⟩
    by_cases high : t.h+13 ≤ x
    · exact use ⟨x-13,0⟩ x u (high_replacement high)
        ⟨by dsimp only;omega,by dsimp only;omega,fun _ ↦ rfl⟩
    exact ⟨some t,some (x,u),⟨_,rfl,⟨by omega,by omega,by omega⟩⟩,ok,rfl,le_rfl⟩

end EdenQuad.Clip
#print axioms EdenQuad.Clip.normalized
