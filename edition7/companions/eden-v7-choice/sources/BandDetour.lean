import BandMetric
import RectExact

/-! A seven-edge undirected witness for the cost of an adjacent pair. The comparison uses just three directed paths inside this witness. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenAxis EdenGammaPaths
open scoped Topology
noncomputable section
namespace EdenBands
open Real EdenRect EdenMirror Finset
set_option autoImplicit false
set_option maxHeartbeats 4200000
set_option maxRecDepth 16000
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

namespace Local
open EdenRace
abbrev Node := Fin 6
abbrev Bond := Fin 7

def pos (i : Node) : Vertex :=
  [(0,0),(1,0),(0,1),(1,1),(0,-1),(1,-1)].getD i.val (0,0)

def source (e : Bond) : Node := [0,0,2,3,0,4,5].getD e.val 0
def dest (e : Bond) : Node := [1,2,3,1,4,5,1].getD e.val 0
def dir (e : Bond) : Step :=
  [Step.east,.north,.east,.south,.south,.east,.north].getD e.val Step.east
def edge (e : Bond) := (dir e).edge (pos (source e))
def mesh : EdenRace.Graph Node Bond where
  goal i := i = 1
  arc e x y := source e = x ∧ dest e = y

def active (A : Finset Node) := univ.filter fun e : Bond ↦ source e ∈ A ∧ dest e ∉ A
def next (A : Finset Node) (e : Bond) := insert (dest e) A
def exactCost : ℕ → Finset Node → ℚ
  | 0, _ => 0
  | k+1, A =>
    if 1 ∈ A then 0 else
    (1 + ∑ e ∈ active A, exactCost k (next A e)) / (active A).card

theorem answer : exactCost 5 {0} = 65/81 := by decide +kernel

theorem injective : Function.Injective edge := by
  have q : ∀ i j, edge i=edge j → i=j := by decide +kernel
  exact fun _ _ ↦ q _ _

theorem directed : ∀ e : Bond, pos (source e) + (dir e).delta = pos (dest e) := by
  decide +kernel

variable {A : Finset Node} {e : Bond}
theorem active0 (mem : 0∈A) (out : 1∉A) : (active A).Nonempty :=
  ⟨0,mem_filter.mpr ⟨mem_univ _,mem,out⟩⟩

theorem edge_out (h : e∈active A) : source e ∈ A ∧ dest e ∉ A := (mem_filter.mp h).2

theorem front (miss : 1∉A) : mesh.Front (↑A) (active A) where
  away := fun v hv e ↦ miss ((show v=1 from e) ▸ (show v∈A from hv))
  active := by
    rintro e x ⟨hx,y,hy,h⟩
    obtain ⟨rfl,rfl⟩ := (show source e = y ∧ dest e = x from h)
    exact mem_filter.mpr ⟨mem_univ _,hy,hx⟩
  outer := by
    intro e he v x h _
    rw [← show source e = v from h.1]
    exact (edge_out he).1

theorem change (ha : e ∈ active A) : mesh.Expand (↑A) e (↑(next A e)) := by
  intro x
  rw [mem_coe,next,mem_insert]
  rcases edge_out ha with ⟨h,j⟩
  constructor
  · rintro (rfl|p)
    · exact Or.inr ⟨j,_,h,rfl,rfl⟩
    exact Or.inl p
  rintro (t|⟨_,y,_,a⟩)
  · exact Or.inr t
  exact Or.inl a.2.symm

theorem exists_route (h : 0 ∈ A) : ∃ p, mesh.route (↑A) p :=
  ⟨{0},0,h,.step (mem_singleton_self _) ⟨rfl,rfl⟩ (.target rfl)⟩

theorem greater (ha : e∈active A) : A.card < (next A e).card := by
  rw [next,card_insert_of_notMem (edge_out ha).2]
  omega
end Local

end EdenBands
#print axioms EdenBands.Local.injective
#print axioms EdenBands.Local.front
#print axioms EdenBands.Local.answer
