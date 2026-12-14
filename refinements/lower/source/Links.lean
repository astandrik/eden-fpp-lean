import JointState
open OAI.PlanarFPP EdenLower EdenRace Finset
noncomputable section
namespace EdenJoint

variable {N n : ℕ} {H : Starts (Rows N)}

/-- The auxiliary label carries its own state so it cannot collide with a real edge. -/
abbrev Ghost (H : Starts (Rows N)) (n : ℕ) := Σ z : Joint H n, ↥(marks (ht z))
abbrev Wire (H : Starts (Rows N)) (n : ℕ) := Clock N (Ghost H n)
abbrev GraphAt (H : Starts (Rows N)) (n : ℕ) := boxGraph N n (Ghost H n)

open scoped Classical

def arc (e : Wire H n) (v x : Vertex) (s : Step) : Prop :=
  match e with
  | .inl a => InBox N v ∧ InBox N x ∧ s.edge v = a.val ∧ x = v + s.delta
  | .inr _ => False

theorem arc_iff {e : Wire H n} {v x : Vertex} :
    (GraphAt H n).arc e v x ↔ ∃ s, arc e v x s := by
  cases e <;> simp [GraphAt,boxGraph,arc]

theorem two_arcs {e : Wire H n} {v x w y : Vertex} {s t : Step}
    (a : arc e v x s) (b : arc e w y t) :
    (v=w ∧ x=y ∧ s=t) ∨ (v=y ∧ w=x) := by
  cases e with
  | inr _ => exact False.elim a
  | inl e =>
    obtain ⟨_,_,p,rfl⟩ := a
    obtain ⟨_,_,q,rfl⟩ := b
    rcases edge_or_swap (p.trans q.symm) with ⟨rfl,rfl⟩|u
    · exact Or.inl ⟨rfl,rfl,rfl⟩
    · exact Or.inr u

theorem ends {e : Wire H n} {v x : Vertex} {s : Step} (a : arc e v x s) :
    InBox N x ∧ x = v+s.delta := by
  cases e with
  | inr _ => exact False.elim a
  | inl _ => exact ⟨a.2.1,a.2.2.2⟩

theorem unique_exit {B : Set Vertex} {e : Wire H n} {v x : Vertex} {s : Step}
    (a : arc e v x s) (hv : v ∈ B) (_hx : x ∉ B) {w y : Vertex} {t : Step}
    (b : arc e w y t) (hy : y ∉ B) : v=w ∧ x=y ∧ s=t := by
  rcases two_arcs a b with ok|⟨rfl,_⟩
  · exact ok
  · exact (hy hv).elim

theorem same_wire {e d : Wire H n} {v x w y : Vertex} {s t : Step}
    (a : arc e v x s) (b : arc d w y t) (eq : label N s x = label N t y) : e=d := by
  obtain ⟨rfl,rfl⟩ := label_inj (ends a).1 (ends b).1 eq
  have hw : v = w := add_right_cancel ((ends a).2.symm.trans (ends b).2)
  subst w
  cases e with
  | inr _ => exact False.elim a
  | inl e =>
    cases d with
    | inr _ => exact False.elim b
    | inl d => exact congrArg Sum.inl (Subtype.ext (a.2.2.1.symm.trans b.2.2.1))

def leaving (z : Joint H n) (e : Wire H n) := ∃ x, (GraphAt H n).exit (seen z) e x

/-- Only boundary exits going strictly beyond the old height use a wall clock. -/
def needs (z : Joint H n) (t : Mark N) (e : Wire H n) : Prop :=
  ∃ v x s, v ∈ seen z ∧ x ∉ seen z ∧ arc e v x s ∧ ¬ Covered (ht z) x ∧ label N s x = t

theorem needs_dir {z : Joint H n} {t u : Mark N} {e : Wire H n}
    (a : needs z t e) (b : needs z u e) : t = u := by
  obtain ⟨v,x,s,hv,hx,h₁,_,rfl⟩ := a
  obtain ⟨w,y,r,_,hy,h₂,_,rfl⟩ := b
  obtain ⟨_,rfl,rfl⟩ := unique_exit h₁ hv hx h₂ hy
  rfl

theorem needs_wire {z : Joint H n} {t : Mark N} {e d : Wire H n}
    (a : needs z t e) (b : needs z t d) : e = d := by
  obtain ⟨v,x,s,_,_,h₁,_,l⟩ := a
  obtain ⟨w,y,r,_,_,h₂,_,r'⟩ := b
  exact same_wire h₁ h₂ (l.trans r'.symm)

theorem no_ghost {z : Joint H n} {t : Mark N} {d : Ghost H n} :
    ¬needs z t (.inr d) := by
  rintro ⟨_,_,_,_,_,a,_⟩
  exact a

theorem exit_uses_mark {z : Joint H n} {e : Wire H n} {x : Vertex}
    (out : (GraphAt H n).exit (seen z) e x) (no : ¬Covered (ht z) x) :
    ∃ t : ↥(marks (ht z)), needs z t.val e ∧ move (ht z) t.val (x.2 : Rows N) = x.1 := by
  obtain ⟨hx,v,hv,av⟩ := out
  obtain ⟨s,a⟩ := arc_iff.mp av
  have hm : label N s x ∈ marks (ht z) := by
    rw [(ends a).2] at no ⊢
    exact exposed s (z.property.cover v hv) no
  exact ⟨⟨_,hm⟩,⟨v,x,s,hv,hx,a,no,rfl⟩,by simp [move,label]⟩

def wire (z : Joint H n) (t : ↥(marks (ht z))) : Wire H n :=
  if p : ∃ e, needs z t.val e then p.choose else .inr ⟨z,t⟩

theorem wire_of_needs {z : Joint H n} {t : ↥(marks (ht z))} {e : Wire H n}
    (a : needs z t.val e) : wire z t = e := by
  rw [wire,dif_pos (show ∃ d, needs z t.val d from ⟨e,a⟩)]
  exact needs_wire (Exists.choose_spec _) a

theorem wire_inj (z : Joint H n) : Function.Injective (wire z) := by
  intro t u e
  unfold wire at e
  split at e
  next p =>
    have a := p.choose_spec
    split at e
    next q =>
      rw [e] at a
      exact Subtype.ext (needs_dir a q.choose_spec)
    next => rw [e] at a; exact (no_ghost a).elim
  next =>
    split at e
    next q =>
      have a := q.choose_spec
      rw [← e] at a
      exact (no_ghost a).elim
    next => simpa using e

def active (z : Joint H n) : Finset (Wire H n) :=
  univ.filter fun e ↦ leaving z e ∨ ∃ t, wire z t = e

theorem wire_mem (z : Joint H n) (t : ↥(marks (ht z))) : wire z t ∈ active z :=
  mem_filter.mpr ⟨mem_univ _, Or.inr ⟨t,rfl⟩⟩

theorem needs_exit {z : Joint H n} {t : Mark N} {e : Wire H n}
    (a : needs z t e) : leaving z e := by
  obtain ⟨v,x,s,hv,hx,h₁,_⟩ := a
  exact ⟨x,hx,v,hv,arc_iff.mpr ⟨s,h₁⟩⟩

theorem wire_leaving {z : Joint H n} {i : ↥(marks (ht z))} {v x : Vertex} {s : Step}
    (a : arc (wire z i) v x s) : leaving z (wire z i) := by
  unfold wire at a ⊢
  split
  next p => exact needs_exit p.choose_spec
  next p => rw [dif_neg p] at a; exact False.elim a

theorem front (z : Joint H n) (live : ¬ doneAt z) :
    (GraphAt H n).Front (seen z) (active z) := by
  constructor
  · intro x hx goal
    exact live ⟨(x.2 : Rows N),le_trans goal (z.property.cover x hx)⟩
  · exact fun e x he ↦ mem_filter.mpr ⟨mem_univ _,Or.inl ⟨x,he⟩⟩
  · intro e he v x a hx
    obtain ⟨t,h₂⟩ := arc_iff.mp a
    have leave : leaving z e := by
      rcases (mem_filter.mp he).2 with p | ⟨i,rfl⟩
      · exact p
      · exact wire_leaving h₂
    obtain ⟨y,hy,w,hw,h₁⟩ := leave
    obtain ⟨s,h₁⟩ := arc_iff.mp h₁
    exact (unique_exit h₁ hw hy h₂ hx).1 ▸ hw

end EdenJoint
end
#print axioms EdenJoint.wire_inj
#print axioms EdenJoint.front
