import WallBonds

/-! Reindexing the exact boundary sum as an ordered, open list drift. -/
open EdenRect OAI.PlanarFPP
noncomputable section
namespace EdenWall
set_option autoImplicit false
set_option maxHeartbeats 1100000

def delta (F : List ℤ → ℝ) (L : ℕ) (hs : List ℤ) (e : Edge) :=
  F (after L hs e) - F hs

theorem raise_head (L : ℕ) (ps : List ℤ) (i : ℤ) (is : List ℤ) :
    after L (ps ++ i::is) ((i, (ps.length : ℤ) - L), false) =
      ps ++ (i+1)::is := by
  simp [after, outside, height, raiseAt, otherEnd, List.getD_eq_getElem?_getD,
    List.set_append_right]

theorem raise_left (L : ℕ) (ps : List ℤ) {i k : ℤ} (is : List ℤ) (h : i < k) :
    after L (ps ++ i::is) ((k, (ps.length : ℤ) - L), true) =
      ps ++ k::is := by
  simp [after, outside, height, raiseAt, List.getD_eq_getElem?_getD,
    List.set_append_right, not_le.mpr h]

theorem raise_right (L : ℕ) (ps : List ℤ) {i k : ℤ} (j : ℤ) (js : List ℤ) (h : k ≤ i) :
    after L (ps ++ i::j::js) ((k, (ps.length : ℤ) - L), true) =
      ps ++ i::k::js := by
  have e : ((ps.length:ℤ) - L + 1 + L).toNat = ps.length + 1 := by omega
  simp [after, outside, height, raiseAt, otherEnd, List.getD_eq_getElem?_getD,
    List.set_append_right, h,e]

theorem across_sum (F : List ℤ → ℝ) (L : ℕ) (ps : List ℤ) (i : ℤ) (is : List ℤ) :
    (∑ e ∈ across ((ps.length : ℤ) - L) i is, delta F L (ps ++ i::is) e) =
    pair F ps i is := by
  cases is with
  | nil => simp [pair, across]
  | cons j js =>
    have disj : Disjoint (Finset.Ioc i j) (Finset.Ioc j i) := by
      simp only [Finset.disjoint_left, Finset.mem_Ioc]
      omega
    rw [pair, across, Finset.sum_image, Finset.sum_union disj]
    · congr 1
      · apply Finset.sum_congr rfl
        intro k hk
        rw [delta, raise_left L ps _ (Finset.mem_Ioc.mp hk).1]
      · apply Finset.sum_congr rfl
        intro k hk
        rw [delta, raise_right L ps _ _ (Finset.mem_Ioc.mp hk).2]
    · intro a _ b _ eq
      exact congrArg (fun e : Edge => e.1.1) eq

theorem front_sum (F : List ℤ → ℝ) (L : ℕ) (ps hs : List ℤ) :
    (∑ e ∈ bonds ((ps.length : ℤ) - L) hs, delta F L (ps ++ hs) e) =
    front F ps hs := by
  induction hs generalizing ps with
  | nil => simp [front,bonds]
  | cons i is ih =>
    let y := (ps.length : ℤ) - L
    have no : ((i,y),false) ∉ across y i is ∪ bonds (y+1) is := by
      rw [Finset.mem_union, or_iff_right (across_east i y y i is)]
      intro he
      have bad : y + 1 ≤ y := bonds_bound he
      omega
    have disj : Disjoint (across y i is) (bonds (y+1) is) := by
      apply Finset.disjoint_left.mpr
      intro a ha hb
      have bad := bonds_bound hb
      cases is with
      | nil => simp [across] at ha
      | cons j js =>
        obtain ⟨k,_,rfl⟩ := Finset.mem_image.mp ha
        change y+1 ≤ y at bad
        omega
    have tail := ih (ps ++ [i])
    have ee : ((ps ++ [i]).length : ℤ) - L = (ps.length : ℤ) - L + 1 := by
      simp only [List.length_append, List.length_singleton]
      omega
    rw [ee, List.append_assoc, List.singleton_append] at tail
    rw [bonds, Finset.sum_insert no, Finset.sum_union disj, tail, across_sum,
      delta, raise_head, front, add_assoc]

theorem drift_sum {L : ℕ} {hs : List ℤ} (hl : 0 < L) (h : fits L hs) (F : List ℤ → ℝ) :
    (∑ e ∈ boundaryEdges L (sites L hs), (F (after L hs e.val) - F hs)) =
    drift F hs := by
  refine (boundary_sum hl h (delta F L hs)).trans ?_
  simpa only [List.length_nil,Nat.cast_zero,zero_sub,List.nil_append,drift] using
    front_sum F L [] hs

end EdenWall
#print axioms EdenWall.drift_sum
