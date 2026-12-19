import TriClipBend
import TriClipEnd

/-! Saturating an exterior row preserves the actual price and can only
decrease its allowed credit. A missing exterior admits the same reduction
as a real row below every relevant threshold. -/
noncomputable section
namespace EdenTri.Clip
open Paid
set_option autoImplicit false
set_option maxRecDepth 18000
set_option maxHeartbeats 5000000

variable {i j s : Row} {a b a' b' : Atm} {l r l' r' : Option Row}
  {η ε lam : ℝ} {x : ℤ} {t : Fin 4} {W : Two}

structure FirstMono (W : Two) : Prop where
  blank : ∀ a b, b ≠ none → W a b ≤ W none b
  height : ∀ (x y : ℤ) (t : Fin 4) b, x ≤ y → W (some (y,t)) b ≤ W (some (x,t)) b

/-- For an input attached to i, these observations are the only ones used
by the contact and by the credit arriving from the other side. -/
structure Fit (i : Row) (l : Option Row) (a : Atm) (l' : Option Row) (a' : Atm) : Prop where
  raise : Later a a'
  side : SideOK i l a → SideOK i l' a'
  donor : Donor i.h l a → Donor i.h l' a'
  same : ∀ F : Atm → ℝ, (∀ x t, x ≤ i.h-29 → F (some (x,t)) = F none) →
    pass G l a F = pass G l' a' F

theorem Fit.trans (p : Fit i l a l' a') (q : Fit i l' a' r b) : Fit i l a r b := by
  refine ⟨?_,q.side ∘ p.side,q.donor ∘ p.donor,fun f h ↦ (p.same f h).trans (q.same f h)⟩
  intro x t hx
  obtain ⟨y,e,u⟩ := p.raise x t hx
  obtain ⟨z,g,v⟩ := q.raise y t e
  exact ⟨z,g,u.trans v⟩

theorem Replace.fit (p : Replace j s a a') (i : Row) : Fit i (some j) a (some s) a' :=
  ⟨p.raise,p.side i,p.donor i.h,fun F _ ↦ by rw [pass,pass,p.same]⟩

theorem Fit.pair (p : Fit i l a l' a') (ok : PairOK i j l r a b) :
    PairOK i j l' r a' b :=
  ⟨ok.left,ok.right,p.side ok.lSide,ok.rSide,
    fun h ↦ (ok.lNeed h).imp_right p.donor,ok.rNeed,
    fun u v eq ↦ (ok.common u v eq).imp_left p.donor⟩

theorem Fit.same_value (p : Fit i l a l' a') (j : Row) (r : Option Row) (b : Atm) :
    pairValue G join01 edge01 i j l r a b = pairValue G join01 edge01 i j l' r a' b := by
  apply p.same
  intro x t hx
  exact pass_eq _ _ fun v ↦ contact_first_low i j x t v hx

theorem Fit.allowance (p : Fit i l a l' a') (h : FirstMono W)
    (j : Row) (r : Option Row) (b : Atm) :
    EdenTri.allowance G W i j l' r a' b ≤ EdenTri.allowance G W i j l r a b := by
  have fixed : triple G j i l a (W b) = triple G j i l' a' (W b) := by
    apply p.same
    intro x t low
    rw [G_low i x t (by omega)]
  have variableTerm : triple G i j r b (W a') ≤ triple G i j r b (W a) := by
    apply pass_le
    intro v
    apply act_mono _ (growth.positive _ _)
    intro q
    apply act_mono _ (growth.positive _ _)
    intro u
    rcases a with _|⟨x,t⟩
    · exact h.blank a' (some u) (by simp)
    obtain ⟨y,e,hxy⟩ := p.raise x t rfl
    rw [e]
    exact h.height x y t _ hxy
  rw [EdenTri.allowance,EdenTri.allowance,fixed]
  exact sub_le_sub_right (add_le_add_left variableTerm _) _

def pivot (i : Row) : Row := ⟨i.h-38,0⟩

def Focus (i : Row) (l : Option Row) (a : Atm) : Prop :=
  ∃ (s : Row) (x : ℤ) (t : Fin 4), l = some s ∧ a = some (x,t) ∧
    Window s x ∧ i.h-38 ≤ max s.h x ∧ max s.h x ≤ 53

theorem pivot_focus (i : Row) (hi : i.h ≤ 0) (t : Fin 4) :
    Focus i (some (pivot i)) (some (i.h-38,t)) := by
  refine ⟨_,_,_,rfl,rfl,?_⟩
  simp only [Window,pivot]
  omega

theorem bottom_value (s : Row) (x : ℤ) (t : Fin 4) (h : max s.h x ≤ i.h-38)
    (F : Atm → ℝ) (low : ∀ x t, x ≤ i.h-29 → F (some (x,t)) = F none) :
    pass G (some s) (some (x,t)) F = F none := by
  apply on_row
  intro p hp
  have u := upper_support s x t p hp
  exact low p.2.1 p.2.2 (by omega)

theorem fit_empty (i : Row) :
    Fit i none none (some (pivot i)) (some (i.h-38,0)) := by
  refine ⟨?_,?_,?_,?_⟩
  · intro x t e
    contradiction
  · exact fun _ ↦ ⟨show (0:ℕ) ≤ 2 by decide,Or.inl (Or.inl rfl)⟩
  · rintro ⟨_,h,_⟩
    contradiction
  · intro F low
    exact (bottom_value (i:=i) (pivot i) _ 0 (by simp [pivot]) F low).symm

theorem fit_bottom (s : Row) (x : ℤ) (t : Fin 4) (h : max s.h x ≤ i.h-38) :
    Fit i (some s) (some (x,t)) (some (pivot i)) (some (i.h-38,t)) := by
  refine ⟨?_,?_,?_,?_⟩
  · rintro p r eq
    cases eq
    exact ⟨_,rfl,by omega⟩
  · exact fun _ ↦ ⟨show (0:ℕ) ≤ 2 by decide,Or.inl (Or.inl rfl)⟩
  · rintro ⟨k,eq,own,_⟩
    injection eq with e
    subst k
    unfold Row.owns at own
    omega
  · intro F low
    rw [bottom_value s x t h F low,
      bottom_value (i:=i) (pivot i) (i.h-38) t (by simp [pivot]) F low]

theorem pass_const (l : Option Row) (a : Atm) (c : ℝ) :
    pass G l a (fun _ ↦ c) = c := by
  cases l with
  | none => rfl
  | some s => exact act_const growth s a c

theorem zero_high (hi : i.h ≤ 0) (hj : j.h ≤ 0) (s : Row) (x : ℤ) (t : Fin 4)
    (w : Window s x) (high : 54 ≤ max s.h x) (r : Option Row) (b : Atm) :
    pairValue G join01 edge01 i j (some s) r (some (x,t)) b = 0 := by
  rw [pairValue,pass]
  apply on_row
  intro p hp
  have y := lower_support w t p hp
  have eq : contact G join01 edge01 i j (some p.2) = fun _ ↦ 0 :=
    funext fun u ↦ contact_first_high i j p.2.1 p.2.2 u (by omega)
  rw [eq,pass_const]

theorem focus_side (hi : i.h ≤ 0) (hj : j.h ≤ 0) (side : SideOK i l a)
    (r : Option Row) (b : Atm) :
    pairValue G join01 edge01 i j l r a b = 0 ∨
      ∃ l' a', Fit i l a l' a' ∧ Focus i l' a' := by
  cases l with
  | none =>
    change a=none at side
    subst a
    exact Or.inr ⟨_,_,fit_empty i,pivot_focus i hi _⟩
  | some s =>
    obtain ⟨q,x,t,w,p⟩ := window s a
    have link := p.fit i
    by_cases low : max q.h x ≤ i.h-38
    · exact Or.inr ⟨_,_,link.trans (fit_bottom q x t low),pivot_focus i hi _⟩
    by_cases high : 54 ≤ max q.h x
    · exact Or.inl ((link.same_value j r b).trans (zero_high hi hj q x t w high r b))
    exact Or.inr ⟨_,_,link,_,_,_,rfl,rfl,w,by omega,by omega⟩

end EdenTri.Clip
#print axioms EdenTri.Clip.Fit.same_value
#print axioms EdenTri.Clip.Fit.allowance
#print axioms EdenTri.Clip.focus_side
