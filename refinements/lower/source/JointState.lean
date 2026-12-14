import Marks
import RaceModel
open OAI.PlanarFPP EdenLower EdenRace Finset
noncomputable section
namespace EdenJoint

variable {N n : ℕ}

def Covered (h : Ht N) (x : Vertex) : Prop := x.1 ≤ h (x.2 : Rows N)

def label (N : ℕ) (s : Step) (x : Vertex) : Mark N := ((x.2 : Rows N),s,x.1)

theorem exposed {v : Vertex} {h : Ht N} (s : Step) (hv : Covered h v)
    (hx : ¬Covered h (v+s.delta)) : label N s (v+s.delta) ∈ marks h := by
  unfold Covered at hv hx
  cases s <;> simp [label, mem_marks, Step.delta] at hx ⊢ <;> omega

theorem label_inj {x y : Vertex} {s t : Step} (hx : InBox N x) (hy : InBox N y)
    (e : label N s x = label N t y) : x = y ∧ s = t := by
  simp only [label, Prod.mk.injEq] at e
  exact ⟨Prod.ext e.2.2 (row_cast_inj hx hy e.1),e.2.1⟩

theorem edge_or_swap {v z : Vertex} {s t : Step} (eq : s.edge v = t.edge z) :
    (v=z ∧ s=t) ∨ (v=z+t.delta ∧ z=v+s.delta) := by
  cases s <;> cases t <;>
    simp [Step.edge, Step.delta, Prod.ext_iff] at eq ⊢ <;> omega

/-- All occupied vertices are covered, and the initial row contains 0. -/
structure Valid (H : Starts (Rows N)) (n : ℕ) (h : Ht N) (B : Set Vertex) : Prop where
  lower : H.val ≤ h
  upper : ∀ i, h i ≤ max (H.val i) n
  orig : 0 ∈ B
  box : ∀ x ∈ B, InBox N x
  cover : ∀ x ∈ B, Covered h x

abbrev Joint (H : Starts (Rows N)) (n : ℕ) :=
  {p : Ht N × Set Vertex // Valid H n p.1 p.2}

theorem finite_box (N : ℕ) : {v | InBox N v}.Finite := by
  apply (Set.finite_Icc (-(N:ℤ),-(N:ℤ)) ((N:ℤ),(N:ℤ))).subset
  rintro ⟨a,b⟩ ⟨l,r,s,t⟩
  exact ⟨⟨l,s⟩,⟨r,t⟩⟩

instance finite_joint (H : Starts (Rows N)) (n : ℕ) : Fintype (Joint H n) := by
  let V := {v | InBox N v}
  let upper : Ht N := fun i ↦ max (H.val i) n
  have b : {B : Set Vertex | B ⊆ V}.Finite := (finite_box N).powerset
  have c := (Set.finite_Icc H.val upper).prod b
  exact (c.subset (fun p (hp : Valid H n p.1 p.2) ↦
    ⟨⟨hp.lower,hp.upper⟩,fun x hx ↦ hp.box x hx⟩)).fintype

variable {H : Starts (Rows N)}
def ht (z : Joint H n) : Ht N := z.val.1
def seen (z : Joint H n) : Set Vertex := z.val.2
def doneAt (z : Joint H n) := ∃ i, (n:ℤ) ≤ ht z i

def initial (H : Starts (Rows N)) (n : ℕ) : Joint H n :=
  ⟨(H.val,{0}), ⟨le_rfl,fun _ ↦ le_max_left .., rfl, by
    intro x hx
    obtain rfl : x = 0 := hx
    simp [InBox], by
    intro x hx
    obtain rfl : x = 0 := hx
    simpa [Covered] using H.property⟩⟩

theorem move_upper {z : Joint H n} (live : ¬ doneAt z)
    (a : Mark N) (ha : a ∈ marks (ht z)) (i : Rows N) :
    move (ht z) a i ≤ max (H.val i) n := by
  have lt (j) : ht z j < n := lt_of_not_ge (fun e ↦ live ⟨j,e⟩)
  by_cases e : i = a.1
  · subst i; simp only [move,Function.update_self]
    apply le_max_of_le_right
    rcases (marks_step a ha).2 with hm|⟨j,hm⟩
    · have := lt a.1; omega
    · exact hm.trans (lt j).le
  · rw [move, Function.update_of_ne e]; exact z.property.upper _

end EdenJoint
end
#print axioms EdenJoint.edge_or_swap
#print axioms EdenJoint.finite_joint
