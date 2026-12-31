import WallReach

/-! A list of rows gives one east edge per row and the vertical cut strictly
above the shorter height at each interior interface. There is no seam. -/
open EdenRect OAI.PlanarFPP
noncomputable section
namespace EdenWall
set_option autoImplicit false
set_option maxHeartbeats 2000000

def across (y i : ℤ) : List ℤ → Finset Edge
  | [] => ∅
  | j :: _ => ((Finset.Ioc i j) ∪ (Finset.Ioc j i)).image fun k : ℤ => ((k,y),true)

def bonds : ℤ → List ℤ → Finset Edge
  | _, [] => ∅
  | y, i :: is => insert ((i,y),false) (across y i is ∪ bonds (y+1) is)

theorem across_east (x y z i : ℤ) (is : List ℤ) : ((x,z),false) ∉ across y i is := by
  cases is <;> simp [across]

theorem across_north (x y z i j : ℤ) (js : List ℤ) :
    ((x,z),true) ∈ across y i (j::js) ↔
    y = z ∧ ((i < x ∧ x ≤ j) ∨ (j < x ∧ x ≤ i)) := by
  simp [across, Finset.mem_Ioc, and_comm]

theorem bonds_bound {e : Edge} {y : ℤ} {hs : List ℤ} (h : e ∈ bonds y hs) :
    y ≤ e.1.2 := by
  induction hs generalizing y with
  | nil => simp [bonds] at h
  | cons i is ih =>
    rw [bonds, Finset.mem_insert, Finset.mem_union] at h
    rcases h with rfl | ha | hb
    · exact le_rfl
    · cases is
      · simp [across] at ha
      · obtain ⟨k,_,rfl⟩ := Finset.mem_image.mp ha
        exact le_rfl
    · have t := ih hb
      omega

theorem east_iff (x y z : ℤ) (hs : List ℤ) :
    ((x,z),false) ∈ bonds y hs ↔
      y ≤ z ∧ z < y + (hs.length : ℤ) ∧ x = hs.getD (z-y).toNat 0 := by
  induction hs generalizing y with
  | nil => simp [bonds]; omega
  | cons i is ih =>
    simp only [bonds, Finset.mem_insert, Finset.mem_union, across_east, false_or, ih,
      Prod.mk.injEq, and_true, List.length_cons, Nat.cast_add, Nat.cast_one]
    rcases lt_trichotomy z y with h|h|h
    · omega
    · subst z
      simp [List.getD_eq_getElem?_getD]
    · have e : (z-y).toNat = (z-(y+1)).toNat+1 := by omega
      rw [e]
      simp only [List.getD_eq_getElem?_getD, List.getElem?_cons_succ]
      omega

theorem north_iff (x y z : ℤ) (hs : List ℤ) :
    ((x,z),true) ∈ bonds y hs ↔
      y ≤ z ∧ z+1 < y + (hs.length : ℤ) ∧
      ((hs.getD (z-y).toNat 0 < x ∧ x ≤ hs.getD (z+1-y).toNat 0) ∨
      (hs.getD (z+1-y).toNat 0 < x ∧ x ≤ hs.getD (z-y).toNat 0)) := by
  induction hs generalizing y with
  | nil => simp [bonds]
  | cons i is ih =>
    simp only [bonds, Finset.mem_insert, Finset.mem_union, ih, Prod.mk.injEq,
      Bool.true_eq_false, and_false, false_or, List.length_cons, Nat.cast_add, Nat.cast_one]
    rcases lt_trichotomy z y with h|h|h
    · cases is with
      | nil => simp only [across, Finset.notMem_empty, false_or]; omega
      | cons j js => rw [across_north]; omega
    · subst z
      cases is with
      | nil => simp only [across, Finset.notMem_empty, false_or,List.length_nil]; omega
      | cons j js =>
        rw [across_north]
        simp [List.getD_eq_getElem?_getD]
    · have e : (z-y).toNat = (z-(y+1)).toNat+1 := by omega
      have f : (z+1-y).toNat = (z+1-(y+1)).toNat+1 := by omega
      have ha : ((x,z),true) ∉ across y i is := by
        cases is with
        | nil => simp [across]
        | cons j js => rw [across_north]; omega
      rw [or_iff_right ha, e, f]
      simp only [List.getD_eq_getElem?_getD, List.getElem?_cons_succ]
      omega

theorem mem_sites {L : ℕ} {hs : List ℤ} {p : Vertex} :
    p ∈ sites L hs ↔ p ∈ nodes L ∧ p.1 ≤ height L hs p.2 :=
  Finset.mem_filter

theorem bonds_iff {L : ℕ} {hs : List ℤ} (hl : 0 < L) (h : fits L hs)
    (e : Edge) : e ∈ bonds (-(L:ℤ)) hs ↔
      e ∈ edges L ∧ ((e.1 ∈ sites L hs ∧ otherEnd e ∉ sites L hs) ∨
      (otherEnd e ∈ sites L hs ∧ e.1 ∉ sites L hs)) := by
  have hg {z : ℤ} (a : -(L:ℤ) ≤ z) (b : z ≤ L) :
      0 ≤ height L hs z ∧ height L hs z ≤ 2*(L:ℤ) :=
    h.2 _ (height_mem h.1 a b)
  unfold height at hg
  rcases e with ⟨⟨x,z⟩,d⟩
  cases d
  · simp only [east_iff, h.1, Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat, Nat.cast_one,
      in_edges, mem_sites, mem_nodes, otherEnd, Bool.false_eq_true, ite_false,
      Prod.fst_add, Prod.snd_add, add_zero, sub_neg_eq_add, height]
    by_cases lo : -(L:ℤ) ≤ z
    · by_cases hi : z ≤ L
      · have u := hg lo hi
        omega
      · omega
    · omega
  · simp only [north_iff, h.1, Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat, Nat.cast_one,
      in_edges, mem_sites, mem_nodes, otherEnd, ite_true,
      Prod.fst_add, Prod.snd_add, add_zero, sub_neg_eq_add, height]
    by_cases lo : -(L:ℤ) ≤ z
    · by_cases hi : z+1 ≤ L
      · have u := hg lo (by omega)
        have v := hg (z := z+1) (by omega) hi
        omega
      · omega
    · omega

theorem boundary_sum {L : ℕ} {hs : List ℤ} (hl : 0 < L) (h : fits L hs) (g : Edge → ℝ) :
    (∑ e ∈ boundaryEdges L (sites L hs), g e.val) =
      ∑ e ∈ bonds (-(L:ℤ)) hs, g e := by
  refine Finset.sum_nbij Subtype.val ?_ Subtype.val_injective.injOn ?_ (fun _ _ => rfl)
  · intro e he
    exact (bonds_iff hl h _).mpr ⟨e.property, active.mp he⟩
  · intro e he
    obtain ⟨hed,a⟩ := (bonds_iff hl h e).mp he
    exact ⟨⟨e,hed⟩,active.mpr a,rfl⟩

end EdenWall
#print axioms EdenWall.bonds_iff
#print axioms EdenWall.boundary_sum
