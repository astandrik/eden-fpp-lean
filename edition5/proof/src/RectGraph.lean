import RectCore
import RectFirst

/-! A finite graph with one clock for each unordered bond of the rectangle.
The finite recursion uses only natural numbers, integers, rationals and finite sets. -/
open OAI.PlanarFPP
namespace EdenRect
set_option autoImplicit false
set_option maxHeartbeats 2200000

def coord (L k : ℕ) : Finset ℤ :=
  (Finset.range (k+1)).image fun i : ℕ => (i:ℤ) - L

theorem mem_coord {L k : ℕ} {x : ℤ} :
    x ∈ coord L k ↔ -(L:ℤ) ≤ x ∧ x ≤ (k:ℤ) - L := by
  simp only [coord,Finset.mem_image,Finset.mem_range]
  constructor
  · rintro ⟨i,hi,rfl⟩
    omega
  · intro h
    exact ⟨(x+L).toNat,by omega,by omega⟩

def nodes (L : ℕ) : Finset Vertex :=
  coord L (4*L) ×ˢ coord L (2*L)

theorem mem_nodes {L : ℕ} {p : Vertex} :
    p ∈ nodes L ↔ -(L:ℤ) ≤ p.1 ∧ p.1 ≤ 3*(L:ℤ) ∧ -(L:ℤ) ≤ p.2 ∧ p.2 ≤ L := by
  simp only [nodes,Finset.mem_product,mem_coord]
  omega

def otherEnd (e : Edge) := e.1 + if e.2 then (0,1) else (1,0)

def edges (L : ℕ) : Finset Edge :=
  ((nodes L) ×ˢ (Finset.univ : Finset Bool)).filter (fun e => otherEnd e ∈ nodes L)

abbrev Chord (L : ℕ) := ↥(edges L)

def boundaryEdges (L : ℕ) (A : Finset Vertex) : Finset (Chord L) :=
  Finset.univ.filter fun i => (i.val.1 ∈ A ∧ otherEnd i.val ∉ A) ∨
    (otherEnd i.val ∈ A ∧ i.val.1 ∉ A)

def expand {L : ℕ} (A : Finset Vertex) (i : Chord L) : Finset Vertex :=
  insert i.val.1 (insert (otherEnd i.val) A)

def cost (L : ℕ) : ℕ → Finset Vertex → ℚ
  | 0, _ => 0
  | k+1, A =>
    if far L ∈ A then 0 else
      (1 + ∑ i ∈ boundaryEdges L A, cost L k (expand A i)) /
        (boundaryEdges L A).card

def compute (L : ℕ) : ℚ := cost L (nodes L).card {0} / (2 * (L : ℚ))

def diagram (L : ℕ) : EdenRace.Graph Vertex (Chord L) where
  goal x := x = far L
  arc e x y := (e.val.1 = x ∧ otherEnd e.val = y) ∨
    (otherEnd e.val = x ∧ e.val.1 = y)

theorem origin_mem (L : ℕ) : (0:Vertex) ∈ nodes L := by
  simp only [mem_nodes,Prod.fst_zero,Prod.snd_zero]
  omega

theorem target_mem (L : ℕ) : far L ∈ nodes L := by
  simp only [far,mem_nodes]
  omega

theorem in_edges {L : ℕ} {e : Edge} :
    e ∈ edges L ↔ e.1 ∈ nodes L ∧ otherEnd e ∈ nodes L := by
  simp [edges]

theorem edges_rect (L : ℕ) (e : Edge) : e ∈ edges L ↔ e ∈ rect L := by
  rcases e with ⟨p,b⟩
  cases b
  · change _ ↔ Step.east.edge p ∈ rect L
    rw [in_edges, rect_bond]
    simp only [mem_nodes,otherEnd,Step.delta,Bool.false_eq_true,ite_false]
  · change _ ↔ Step.north.edge p ∈ rect L
    rw [in_edges, rect_bond]
    simp only [mem_nodes,otherEnd,Step.delta,ite_true]

theorem arc_iff {L : ℕ} (e : Chord L) (p q : Vertex) :
    (diagram L).arc e p q ↔ ∃ d : Step, d.edge p = e.val ∧ q = p+d.delta := by
  constructor
  · rcases e with ⟨⟨x,b⟩,he⟩
    intro h
    change (x = p ∧ otherEnd (x,b) = q) ∨ (otherEnd (x,b) = p ∧ x = q) at h
    rcases h with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
    · cases b
      · exact ⟨.east,rfl,rfl⟩
      · exact ⟨.north,rfl,rfl⟩
    · cases b
      · exact ⟨.west,by simp [Step.edge,otherEnd,Prod.ext_iff],
          by simp [Step.delta,otherEnd,Prod.ext_iff]⟩
      · exact ⟨.south,by simp [Step.edge,otherEnd,Prod.ext_iff],
          by simp [Step.delta,otherEnd,Prod.ext_iff]⟩
  · rintro ⟨d,he,rfl⟩
    simp only [diagram,← he]
    cases d <;> simp [Step.edge,Step.delta,otherEnd,Prod.ext_iff]

theorem active {L : ℕ} {A : Finset Vertex} {e : Chord L} :
    e ∈ boundaryEdges L A ↔ (e.val.1 ∈ A ∧ otherEnd e.val ∉ A) ∨
      (otherEnd e.val ∈ A ∧ e.val.1 ∉ A) := by simp [boundaryEdges]

theorem full_front {L : ℕ} {A : Finset Vertex} (h : far L ∉ A) :
    (diagram L).Front (↑A) (boundaryEdges L A) := by
  constructor
  · exact fun _ hx eq => h (eq ▸ hx)
  · rintro e x ⟨hx,v,hv,step⟩
    rcases step with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
    · exact active.mpr (.inl ⟨hv,hx⟩)
    · exact active.mpr (.inr ⟨hv,hx⟩)
  · intro e he v x hw hx
    rcases hw with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
    · exact ((active.mp he).resolve_right (fun u => hx u.1)).1
    · exact ((active.mp he).resolve_left (fun u => hx u.1)).1

theorem expanded {L : ℕ} {A : Finset Vertex} {e : Chord L}
    (he : e ∈ boundaryEdges L A) :
    (diagram L).Expand (↑A) e (↑(expand A e)) := by
  intro x
  have h := active.mp he
  simp only [diagram, EdenRace.Graph.exit, expand,Finset.mem_coe,Finset.mem_insert]
  grind

end EdenRect
#print axioms EdenRect.full_front
#print axioms EdenRect.expanded
#print axioms EdenRect.compute
