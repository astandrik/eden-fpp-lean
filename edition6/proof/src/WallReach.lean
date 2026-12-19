import Mathlib.Data.List.GetD
import WallDrift

/-! Every boundary bond has exactly one outside endpoint. Fill its row to the
west after the discovery. The cost of reaching the original point can only
decrease under this enlargement of the initial vertex set. -/
open EdenRect OAI.PlanarFPP MeasureTheory

noncomputable section
namespace EdenWall
set_option autoImplicit false
set_option maxHeartbeats 2000000

variable {L : ℕ} {hs : List ℤ}

def fits (L : ℕ) (hs : List ℤ) : Prop :=
  hs.length = 2*L+1 ∧ ∀ i ∈ hs, 0 ≤ i ∧ i ≤ 2*(L:ℤ)

def pending (L : ℕ) (hs : List ℤ) : Prop :=
  ∀ i ∈ hs, i < 2*(L:ℤ)

def height (L : ℕ) (hs : List ℤ) (y : ℤ) := hs.getD (y + L).toNat 0

def sites (L : ℕ) (hs : List ℤ) : Finset Vertex :=
  (nodes L).filter (fun p => p.1 ≤ height L hs p.2)

def outside (L : ℕ) (hs : List ℤ) (e : Edge) : Vertex :=
  if e.1.1 ≤ height L hs e.1.2 then otherEnd e else e.1

def raiseAt (L : ℕ) (hs : List ℤ) (p : Vertex) : List ℤ :=
  hs.set (p.2 + L).toNat p.1

def after (L : ℕ) (hs : List ℤ) (e : Edge) : List ℤ :=
  raiseAt L hs (outside L hs e)

theorem height_mem (hsz : hs.length = 2*L+1) {y : ℤ}
    (hy : -(L:ℤ) ≤ y) (hz : y ≤ L) : height L hs y ∈ hs := by
  have hi : (y+L).toNat < hs.length := by omega
  rw [height, List.getD_eq_getElem _ _ hi]
  exact List.getElem_mem hi

theorem origin (h : fits L hs) : (0 : Vertex) ∈ sites L hs := by
  refine Finset.mem_filter.mpr ⟨origin_mem _, ?_⟩
  exact (h.2 _ (height_mem h.1 (y := 0) (by omega) (by omega))).1

theorem miss_point (h : fits L hs) (hp : pending L hs) :
    far L ∉ sites L hs := by
  intro hv
  have lt := hp _ (height_mem h.1 (y := 0) (by omega) (by omega))
  exact (not_le.mpr lt) (Finset.mem_filter.mp hv).2

theorem improve {p : Vertex} (h : fits L hs) (hpn : p ∈ nodes L)
    (hgt : height L hs p.2 < p.1) (hmax : p.1 ≤ 2*(L:ℤ)) :
    fits L (raiseAt L hs p) ∧ insert p (sites L hs) ⊆ sites L (raiseAt L hs p) := by
  obtain ⟨_, _, hlow, hhigh⟩ := mem_nodes.mp hpn
  have alen := h.1
  have idx : (p.2 + L).toNat < hs.length := by omega
  have non := (h.2 _ (height_mem h.1 hlow hhigh)).1
  have ge : 0 ≤ p.1 := by omega
  have at_row (y : ℤ) :
      height L (raiseAt L hs p) y =
        if (p.2+L).toNat = (y+L).toNat then p.1 else height L hs y := by
    simp only [height, raiseAt, List.getD_eq_getElem?_getD, List.getElem?_set, if_pos idx]
    split <;> rfl
  constructor
  · refine ⟨by simpa only [raiseAt,List.length_set] using h.1, ?_⟩
    intro i hi
    obtain ⟨j,hj,rfl⟩ := List.mem_iff_getElem.mp hi
    unfold raiseAt at *
    rw [List.getElem_set hj]
    split
    · exact ⟨ge,hmax⟩
    · exact h.2 _ (List.getElem_mem _)
  · intro v hv
    rcases Finset.mem_insert.mp hv with rfl | hw
    · exact Finset.mem_filter.mpr ⟨hpn, by rw [at_row, if_pos rfl]⟩
    obtain ⟨hvn,hle⟩ := Finset.mem_filter.mp hw
    refine Finset.mem_filter.mpr ⟨hvn, ?_⟩
    rw [at_row]
    split
    · rename_i he
      have eq : height L hs v.2 = height L hs p.2 := by unfold height; rw [he]
      exact hle.trans (eq.le.trans hgt.le)
    · exact hle

theorem step_ok (h : fits L hs) (hp : pending L hs)
    {e : Chord L} (he : e ∈ boundaryEdges L (sites L hs)) :
    fits L (after L hs e.val) ∧ expand (sites L hs) e ⊆ sites L (after L hs e.val) := by
  obtain ⟨ha,hb⟩ := in_edges.mp e.property
  have hstep : (otherEnd e.val).1 = e.val.1.1 ∨ (otherEnd e.val).1 = e.val.1.1 + 1 := by
    simp only [otherEnd,Prod.fst_add]
    split <;> simp
  have limit {v : Vertex} (hv : v ∈ sites L hs) : v.1 < 2*(L:ℤ) := by
    obtain ⟨hv',hle⟩ := Finset.mem_filter.mp hv
    obtain ⟨_,_,lo,hi⟩ := mem_nodes.mp hv'
    exact hle.trans_lt (hp _ (height_mem h.1 lo hi))
  unfold after outside
  rcases active.mp he with ⟨u,v⟩|⟨u,v⟩
  · rw [if_pos (Finset.mem_filter.mp u).2]
    have gt : height L hs (otherEnd e.val).2 < (otherEnd e.val).1 :=
      lt_of_not_ge fun z => v (Finset.mem_filter.mpr ⟨hb,z⟩)
    have lt := limit u
    have b := improve h hb gt (by omega)
    rw [expand,Finset.insert_comm,Finset.insert_eq_of_mem u]
    exact b
  · have gt : height L hs e.val.1.2 < e.val.1.1 :=
      lt_of_not_ge fun z => v (Finset.mem_filter.mpr ⟨ha,z⟩)
    rw [if_neg (not_le.mpr gt)]
    have lt := limit u
    have b := improve h ha gt (by omega)
    rw [expand,Finset.insert_eq_of_mem u]
    exact b

theorem expected_antitone {A B : Finset Vertex} (ha : (0:Vertex) ∈ A) (ab : A ⊆ B) :
    expected L B ≤ expected L A := by
  have ia := available (L := L) ha
  have ib := available (L := L) (ab ha)
  apply integral_mono (time_int ib) (time_int ia)
  intro w
  apply EdenRace.Graph.le_time ia
  rintro p ⟨v,hv,hr⟩
  exact EdenRace.Graph.time_le _ (show (diagram L).route (↑B) p from ⟨v,ab hv,hr⟩)

theorem expected_nonnegative (h : fits L hs) : 0 ≤ expected L (sites L hs) :=
  integral_nonneg (EdenRace.Graph.time_nonneg (available (L := L) (origin h)))

end EdenWall
#print axioms EdenWall.expected_antitone
#print axioms EdenWall.step_ok
