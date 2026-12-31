import Q7Support
import Q7Flat

/-! Enlarge the source set at each incoming bond. Reindex the unordered
clock sum by its unique missing endpoint and the direction to its donor. -/
noncomputable section
open OAI.PlanarFPP EdenRect Finset
namespace EdenQuad.Phys
set_option autoImplicit false
set_option maxHeartbeats 3000000

variable {T L : ℕ} {f : Field} {x y z : ℤ}
variable {A : Finset Vertex} {p : Vertex} {d : Step}

def outside (A : Finset Vertex) (e : Edge) : Vertex :=
  if e.1 ∈ A then otherEnd e else e.1

def dirs : Finset Step := {.west,.east,.south,.north}

def Incoming (A : Finset Vertex) (p : Vertex) (d : Step) :=
  p ∉ A ∧ p+d.delta ∈ A

instance (A : Finset Vertex) (p : Vertex) (d : Step) : Decidable (Incoming A p d) := by
  unfold Incoming
  infer_instance

theorem bond_form (p : Vertex) (d : Step) :
    ((d.edge p).1 = p ∧ otherEnd (d.edge p) = p+d.delta) ∨
    ((d.edge p).1 = p+d.delta ∧ otherEnd (d.edge p) = p) := by
  cases d <;> simp [Step.edge,otherEnd,Step.delta,Prod.ext_iff]

theorem bond_outside (inc : Incoming A p d) : outside A (d.edge p) = p := by
  unfold outside
  rcases bond_form p d with h|h
  · rw [h.1,if_neg inc.1]
  · rw [h.1,if_pos inc.2,h.2]

theorem bond_mem (sub : A ⊆ nodes T) (hp : p ∈ nodes T)
    (inc : Incoming A p d) : d.edge p ∈ edges T := by
  apply in_edges.mpr
  rcases bond_form p d with h|h <;> rw [h.1,h.2]
  · exact ⟨hp,sub inc.2⟩
  · exact ⟨sub inc.2,hp⟩

theorem to_edge (sub : A ⊆ nodes T) (hp : p ∈ nodes T) (inc : Incoming A p d) :
    (⟨d.edge p,bond_mem sub hp inc⟩ : Chord T) ∈ boundaryEdges T A := by
  apply active.mpr
  simp only
  rcases bond_form p d with h|h <;> rw [h.1,h.2]
  · exact Or.inr ⟨inc.2,inc.1⟩
  · exact Or.inl ⟨inc.2,inc.1⟩

theorem from_edge {e : Chord T} (he : e ∈ boundaryEdges T A) :
    outside A e.val ∈ nodes T ∧ ∃ d, Incoming A (outside A e.val) d ∧
      d.edge (outside A e.val) = e.val := by
  have h := in_edges.mp e.property
  rcases active.mp he with a|a
  · unfold outside
    rw [if_pos a.1]
    obtain ⟨d,hed,eq⟩ := (arc_iff e (otherEnd e.val) e.val.1).mp (Or.inr ⟨rfl,rfl⟩)
    exact ⟨h.2,d,⟨a.2,eq ▸ a.1⟩,hed⟩
  · unfold outside
    rw [if_neg a.2]
    obtain ⟨d,hed,eq⟩ := (arc_iff e e.val.1 (otherEnd e.val)).mp (Or.inl ⟨rfl,rfl⟩)
    exact ⟨h.1,d,⟨a.2,eq ▸ a.1⟩,hed⟩

theorem bond_inj (p : Vertex) {d b : Step} (h : d.edge p = b.edge p) : d = b := by
  cases d <;> cases b <;> simp [Step.edge,Prod.ext_iff] at *

theorem boundary_sum (sub : A ⊆ nodes T) (g : Vertex → ℝ) :
    (∑ e ∈ boundaryEdges T A, g (outside A e.val)) =
      ∑ p ∈ nodes T, ∑ d ∈ dirs, if Incoming A p d then g p else 0 := by
  let hits := ((nodes T) ×ˢ dirs).filter (fun i ↦ Incoming A i.1 i.2)
  have eq : (∑ i ∈ hits, g i.1) = ∑ e ∈ boundaryEdges T A, g (outside A e.val) := by
    have info (i : Vertex × Step) (h : i ∈ hits) :
        i.1 ∈ nodes T ∧ Incoming A i.1 i.2 := by
      obtain ⟨hi,hh⟩ := mem_filter.mp h
      exact ⟨(mem_product.mp hi).1,hh⟩
    refine sum_bij (fun i h ↦ (⟨i.2.edge i.1,bond_mem sub (info i h).1 (info i h).2⟩ :
      Chord T)) ?_ ?_ ?_ ?_
    · exact fun i h ↦ to_edge sub (info i h).1 (info i h).2
    · rintro ⟨p,d⟩ hp ⟨q,b⟩ hq hj
      have he : d.edge p = b.edge q := congrArg Subtype.val hj
      have ho := congrArg (outside A) he
      rw [bond_outside (info (p,d) hp).2,bond_outside (info (q,b) hq).2] at ho
      change p=q at ho
      subst q
      exact Prod.ext rfl (bond_inj p he)
    · intro e he
      obtain ⟨hp,d,hd,key⟩ := from_edge he
      exact ⟨(outside A e.val,d),mem_filter.mpr
        ⟨mem_product.mpr ⟨hp,by cases d <;> simp [dirs]⟩,hd⟩,Subtype.ext key⟩
    · intro i hi
      exact (congrArg g (bond_outside (info i hi).2)).symm
  rw [← eq]
  unfold hits
  rw [sum_filter,sum_product]

theorem allowed_of_incoming (m : p ∈ nodes T)
    (inc : Incoming (sites T f) p d) : Allowed T f p.2 p.1 := by
  have out : ¬ occupied T f p.2 p.1 := fun h ↦ inc.1 (mem_sites.mpr ⟨m,h⟩)
  have hy : inside T p.2 := (mem_nodes.mp m).2.2
  refine ⟨hy,out,?_⟩
  obtain ⟨node,held⟩ := mem_sites.mp inc.2
  have h := held.1
  have inn := (mem_nodes.mp node).2.2
  cases d
  · left
    simp only [Step.delta,Prod.fst_add,Prod.snd_add,add_zero] at h
    omega
  · left
    simp only [Step.delta,Prod.fst_add,Prod.snd_add,add_zero] at h
    omega
  · by_cases nxt : p.1 ≤ (f p.2).h+1
    · exact Or.inl nxt
    simp only [Step.delta,Prod.fst_add,Prod.snd_add,add_zero] at inn held
    have nb : neighbour T p.2 (p.2+1) := ⟨inn, Or.inr rfl⟩
    exact Or.inr ⟨_,nb,outside_donor nb hy (by omega) held⟩
  · by_cases nxt : p.1 ≤ (f p.2).h+1
    · exact Or.inl nxt
    simp only [Step.delta,Prod.fst_add,Prod.snd_add,add_zero,← sub_eq_add_neg] at inn held
    have nb : neighbour T p.2 (p.2-1) := ⟨inn, Or.inl rfl⟩
    exact Or.inr ⟨_,nb,outside_donor nb hy (by omega) held⟩

theorem below_of_miss (len : L ≤ 2*T) (ok : Valid T L f)
    (miss : ∀ p ∈ sites T f, p.1 < (L:ℤ)) : Below T L f := by
  intro y hy
  have m : ((f y).h,y) ∈ nodes T := by
    obtain ⟨a,b,_⟩ := ok.fit y hy
    exact mem_nodes.mpr ⟨by simp only; omega,by simp only; omega,hy⟩
  exact miss _ (mem_sites.mpr ⟨m,head_occupied⟩)

abbrev State (T L : ℕ) := {f : Field // Valid T L f}

def advance (s : State T L) (e : Chord T) : State T L := by
  classical
  let p := outside (sites T s.val) e.val
  let g := changed s.val p.2 p.1
  exact if ok : Valid T L g then ⟨g,ok⟩ else s

theorem advance_eq (s : State T L) (pend : Below T L s.val) {e : Chord T}
    (he : e ∈ boundaryEdges T (sites T s.val)) :
    (advance s e).val = changed s.val (outside (sites T s.val) e.val).2
      (outside (sites T s.val) e.val).1 := by
  classical
  obtain ⟨m,d,inc,_⟩ := from_edge he
  have h := (allowed_of_incoming m inc).valid s.property pend
  unfold advance
  dsimp only
  rw [dif_pos h]

def faster (len : L ≤ 2*T) : EdenPlane.Faster T L (State T L) Unit where
  reached s := sites T s.val
  rank s := (sites T s.val).card
  advance := advance
  slots _ := ∅
  add s _ := s
  orig s := mem_sites.mpr
    ⟨origin_mem _,valid_zero s.property (by simp [inside]) le_rfl⟩
  cap s := card_le_card (fun _ hp ↦ (mem_sites.mp hp).1)
  physical := by
    intro s miss e he
    rw [advance_eq _ (below_of_miss len s.property miss) he]
    obtain ⟨m,d,inc,_⟩ := from_edge he
    have a := allowed_of_incoming m inc
    have sub := a.monotone
    have mem := mem_sites.mpr ⟨m,owns_occupied (T:=T) a.gains⟩
    refine ⟨?_, card_lt_card ⟨sub, fun h ↦ inc.1 (h mem)⟩⟩
    unfold expand
    rcases active.mp he with v|v
    · unfold outside at mem sub ⊢
      rw [if_pos v.1] at mem sub ⊢
      exact insert_subset (sub v.1) (insert_subset mem sub)
    · unfold outside at mem sub ⊢
      rw [if_neg v.2] at mem sub ⊢
      exact insert_subset mem (insert_subset (sub v.1) sub)
  extra := by simp

open scoped Classical in
def initial (T : ℕ) (y : ℤ) : Row := if inside T y then ground else exterior

theorem initial_in (hy : inside T y) : initial T y = ground := by
  rw [initial,if_pos hy]

def start (T L : ℕ) : State T L := by
  refine ⟨initial T,?_,?_,?_,?_⟩
  · intro y hy
    rw [initial_in hy]
    simp [Fit,ground]
  · intro x p ne ok
    obtain ⟨y,py⟩ := ne
    obtain ⟨hy,_,front⟩ := ok y py
    simp [initial_in hy,Front,ground] at front
  · intro x p ne ok
    obtain ⟨y,py⟩ := ne
    obtain ⟨hy,le,miss⟩ := ok y py
    rw [initial_in hy] at le miss
    unfold ground at le miss
    unfold Row.owns at miss
    simp only at le miss
    omega
  · intro y hy
    rw [initial,if_neg hy]

theorem start_sites (T L : ℕ) :
    EdenWall.sites T (EdenWall.flat T) ⊆ sites T (start T L).val := by
  intro p hp
  have m := EdenWall.mem_sites.mp hp
  have z := EdenWall.height_mem (EdenWall.flat_fits T).1 (mem_nodes.mp m.1).2.2.1
    (mem_nodes.mp m.1).2.2.2
  have h : EdenWall.height T (EdenWall.flat T) p.2 = 0 :=
    (List.mem_replicate.mp z).2
  exact mem_sites.mpr ⟨m.1,valid_zero (start T L).property (mem_nodes.mp m.1).2.2
    (m.2.trans_eq h)⟩

end EdenQuad.Phys
#print axioms EdenQuad.Phys.boundary_sum
#print axioms EdenQuad.Phys.faster
#print axioms EdenQuad.Phys.start_sites
