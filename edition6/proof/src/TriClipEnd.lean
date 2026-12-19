import TriClipOrient

/-! Canonicalize a present exterior row to a finite relative input window.
For an exposed end the low and high anchor tails reduce to the blank and
zero, respectively. -/
noncomputable section
namespace EdenTri.Clip
open Paid
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 4500000

variable {i j s : Row} {a b : Atm} {η : ℝ} {x : ℤ} {t : Fin 4}

def Window (s : Row) (x : ℤ) : Prop :=
  -12 ≤ x-s.h ∧ x-s.h ≤ 13 ∧ (x-s.h=13 → s.m=0)

def Later (a b : Atm) : Prop :=
  ∀ u y, a = some (u,y) → ∃ v, b = some (v,y) ∧ u ≤ v

structure Replace (i s : Row) (a b : Atm) : Prop where
  same : G i a = G s b
  raise : Later a b
  side : ∀ j, SideOK j (some i) a → SideOK j (some s) b
  donor : ∀ k, Donor k (some i) a → Donor k (some s) b

theorem strong_later (h : Later a b) (t : Strong i a) : Strong i b := by
  rcases t with hi|⟨p,e,hp⟩
  · exact Or.inl hi
  obtain ⟨v,q,u⟩ := h p.1 p.2 e
  exact Or.inr ⟨(v,p.2),q,by simp only; omega⟩

theorem later_replacement (i : Row) (same : G i a = G i b) (h : Later a b) :
    Replace i i a b := by
  refine ⟨same,h,?_,?_⟩
  · intro j r
    exact ⟨r.1,r.2.imp_left (strong_later h)⟩
  · rintro k ⟨u,e,own,g⟩
    injection e with equation
    subst u
    exact ⟨i,rfl,own,strong_later h g⟩

theorem window (i : Row) (a : Atm) :
    ∃ (s : Row) (x : ℤ) (t : Fin 4), Window s x ∧ Replace i s a (some (x,t)) := by
  rcases a with _ | ⟨x,t⟩
  · refine ⟨i,i.h-12,0,⟨by omega,by omega,by omega⟩,
      later_replacement i (G_low _ _ _ le_rfl).symm ?_⟩
    intro u y e
    contradiction
  by_cases lo : x ≤ i.h-12
  · refine ⟨i,i.h-12,t,⟨by omega,by omega,by omega⟩,later_replacement i ?_ ?_⟩
    · rw [G_low i x t lo,G_low i _ t le_rfl]
    · rintro u y e
      cases e
      exact ⟨_,rfl,lo⟩
  by_cases hi : x < i.h+13
  · refine ⟨i,x,t,⟨by omega,by omega,by omega⟩,later_replacement i rfl ?_⟩
    exact fun _ _ e ↦ ⟨_,e,le_rfl⟩
  let s : Row := ⟨x-13,0⟩
  have up : i.h ≤ s.h := by unfold s; simp only; omega
  refine ⟨s,x,t,⟨by unfold s; simp only; omega,by unfold s; simp only; omega,fun _ ↦ rfl⟩,
    ?_,fun _ _ e ↦ ⟨_,e,le_rfl⟩,?_,?_⟩
  · rw [G_high i x t (by omega),G_high s x t (by unfold s; simp only; omega)]
  · exact fun _ _ ↦ ⟨show (0:ℕ) ≤ 2 by decide,Or.inl (Or.inl rfl)⟩
  · rintro k ⟨u,e,own,_⟩
    injection e with equation
    subst u
    refine ⟨s,rfl,?_,Or.inl rfl⟩
    have m : s.m = 0 := rfl
    unfold Row.owns at *
    omega

theorem upper_support (i : Row) (x : ℤ) (t : Fin 4) (p : ℝ × Pt)
    (h : p ∈ G i (some (x,t))) : p.2.1 ≤ max i.h x + 9 := by
  obtain ⟨q,hq,rfl⟩ := List.mem_map.mp h
  obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hq
  have h := (Join.span (cls i) (-i.h+x) t r hr).2
  change i.h + r.2.1 ≤ max i.h x+9
  omega

theorem lower_support (_h : Window i x) (t : Fin 4) (p : ℝ × Pt)
    (hp : p ∈ G i (some (x,t))) : max i.h x - 14 ≤ p.2.1 := by
  by_cases hi : i.h+12 < x
  · have q := (high_level i x t hi p hp).1
    omega
  have q := min_level i (some (x,t)) p hp
  omega

def EdgeWindow (η : ℝ) : Prop :=
  ∀ (m : ℕ) (h : ℤ) (u : ℕ) (x : ℤ) (t : Fin 4),
    (-37 ≤ max h x ∧ max h x ≤ 44) → (-12 ≤ x-h ∧ x-h ≤ 13) →
      (x-h=13 → u=0) → EdgeOK ⟨0,m⟩ (some ⟨h,u⟩) (some (x,t)) →
      edgeValue G edge01 ⟨0,m⟩ (some ⟨h,u⟩) (some (x,t)) ≤ η

theorem end_bounded (positive : 0 ≤ η) (empty : edge01 ⟨0,0⟩ none none ≤ η)
    (test : EdgeWindow η) (m : ℕ) (s : Row) (x : ℤ) (t : Fin 4) (w : Window s x)
    (ok : EdgeOK ⟨0,m⟩ (some s) (some (x,t))) :
    edgeValue G edge01 ⟨0,m⟩ (some s) (some (x,t)) ≤ η := by
  by_cases lo : max s.h x ≤ -38
  · have plain : m=0 := by
      by_contra nz
      obtain ⟨i,e,own,_⟩ := ok.need nz
      injection e with q
      subst i
      simp only [Row.owns] at own
      omega
    subst m
    change act (G s (some (x,t))) (fun a ↦ edge01 ⟨0,0⟩ a none) ≤ η
    refine (on_row s _ _ (edge01 ⟨0,0⟩ none none) ?_).trans_le empty
    intro p hp
    have q := upper_support s x t p hp
    exact edge_first_low ⟨0,0⟩ p.2.1 p.2.2 none (by simp only; omega)
  by_cases hi : 45 ≤ max s.h x
  · change act (G s (some (x,t))) (fun a ↦ edge01 ⟨0,m⟩ a none) ≤ η
    refine (on_row s _ _ 0 ?_).trans_le positive
    intro p hp
    have q := lower_support w t p hp
    exact edge_first_high ⟨0,m⟩ p.2.1 p.2.2 none (by simp only; omega)
  exact test m s.h s.m x t ⟨by omega,by omega⟩ ⟨w.1,w.2.1⟩ w.2.2 ok

theorem end_from_window (positive : 0 ≤ η) (empty : edge01 ⟨0,0⟩ none none ≤ η)
    (test : EdgeWindow η) : EndTests G edge01 η := by
  apply end_normal
  intro m l a ok
  cases l with
  | none =>
    have plain : m=0 := by
      by_contra nz
      obtain ⟨_,no,_⟩ := ok.need nz
      contradiction
    have ha : a=none := ok.side
    subst a m
    exact empty
  | some i =>
    obtain ⟨s,x,t,w,h⟩ := window i a
    have check := end_bounded positive empty test m s x t w
      ⟨ok.bound,h.side _ ok.side,fun nz ↦ h.donor _ (ok.need nz)⟩
    unfold edgeValue at *
    simp only [pass,h.same] at *
    exact check

end EdenTri.Clip
#check EdenTri.Clip.end_from_window
#print axioms EdenTri.Clip.window
#print axioms EdenTri.Clip.end_from_window
