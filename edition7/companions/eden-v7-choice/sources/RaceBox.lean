import RacePaths
/-! Box geometry and indexing of physical and auxiliary clocks. -/
open OAI.PlanarFPP
noncomputable section
namespace EdenRace

def InBox (N : ℕ) (v : Vertex) :=
  -(N:ℤ) ≤ v.1 ∧ v.1 ≤ N ∧ -(N:ℤ) ≤ v.2 ∧ v.2 ≤ N

def boxEdges (N : ℕ) : Finset Edge :=
  (Finset.Icc (-(N:ℤ)) N ×ˢ Finset.Icc (-(N:ℤ)) N) ×ˢ Finset.univ

@[simp] theorem mem_boxEdges {N : ℕ} {e : Edge} : e ∈ boxEdges N ↔ InBox N e.1 := by
  simp [boxEdges,InBox,and_assoc]

abbrev Clock (N : ℕ) (F : Type) := ↥(boxEdges N) ⊕ F

def boxGraph (N n : ℕ) (F : Type) : Graph Vertex (Clock N F) where
  goal x := (n : ℤ) ≤ x.1
  arc e v x := match e with
    | .inl a => InBox N v ∧ InBox N x ∧ ∃ s : Step, s.edge v = a.val ∧ x = v + s.delta
    | .inr _ => False

def index (N : ℕ) (F : Type) [Fintype F] : Clock N F → Edge
  | .inl e => e.val
  | .inr f => (((Fintype.equivFin F f).val,(N:ℤ)+1),false)

lemma index_inj (N : ℕ) (F : Type) [Fintype F] : Function.Injective (index N F) := by
  have hn (e : ↥(boxEdges N)) (f : F) : index N F (.inl e) ≠ index N F (.inr f) := by
    intro h
    have hu := (mem_boxEdges.mp e.property).2.2.2
    have hh := congrArg (fun z : Edge ↦ z.1.2) h
    change e.val.1.2 = (N:ℤ)+1 at hh
    omega
  rintro (e|f) (b|g) h
  · exact congrArg Sum.inl (Subtype.ext h)
  · exact (hn e g h).elim
  · exact (hn b f h.symm).elim
  · have hh := congrArg (fun z : Edge ↦ z.1.1) h
    simp only [index,Int.natCast_inj] at hh
    exact congrArg Sum.inr ((Fintype.equivFin F).injective (Fin.ext hh))

end EdenRace
end
