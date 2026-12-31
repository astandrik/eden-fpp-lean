import MirrorGeometry
import MirrorTail

/-! Compare the point-to-point passage time with a fixed intermediate height.
A path in the right half-plane may be traversed backwards, using exactly
the same undirected edges. -/
open OAI.PlanarFPP EdenAxis EdenGammaPaths
noncomputable section
namespace EdenMirror

theorem reverse_bonds (p : Vertex) (ds : List Step) :
    bonds (p + displacement ds) (reverseSteps ds) = (bonds p ds).reverse := by
  induction ds generalizing p with
  | nil => rfl
  | cons d ds ih =>
    rw [reverseSteps_cons, bonds_append, displacement_cons, ← add_assoc, ih,
      displacement_reverseSteps, add_neg_cancel_right, bonds, Step.edge_reverse, bonds,
      bonds, List.reverse_cons]

theorem reverse_allowed {A : Set Edge} {p q : Vertex} {ds : List Step}
    (h : Allowed A p q ds) : Allowed A q p (reverseSteps ds) := by
  constructor
  · rw [← h.1, displacement_reverseSteps, add_neg_cancel_right]
  · intro e he
    rw [← h.1, reverse_bonds, List.mem_reverse] at he
    exact h.2 e he

theorem enlarge {A D : Set Edge} {p q : Vertex} {ds : List Step}
    (had : A ⊆ D) (h : Allowed A p q ds) : Allowed D p q ds :=
  ⟨h.1, fun e he => had (h.2 e he)⟩

theorem enlarged_le {A D : Set Edge} {p q : Vertex} (had : A ⊆ D)
    (ha : ∃ ds, Allowed A p q ds) (w : Sample) :
    restricted D p q w ≤ restricted A p q w := by
  let _ : Nonempty {ds // Allowed A p q ds} := nonempty_subtype.mpr ha
  exact le_ciInf fun d => restricted_le_cost (enlarge had d.property) w

theorem reversed_le {A D : Set Edge} {p q : Vertex} (had : A ⊆ D)
    (ha : ∃ ds, Allowed A p q ds) (w : Sample) :
    restricted D q p w ≤ restricted A p q w := by
  let _ : Nonempty {ds // Allowed A p q ds} := nonempty_subtype.mpr ha
  apply le_ciInf
  intro d
  have h := restricted_le_cost (enlarge had (reverse_allowed d.property)) w
  have hcost := pathCost_reverse (weights w) p d.val
  rw [d.property.1] at hcost
  exact h.trans hcost.le

theorem S_sub_tail (m : ℕ) : S m ⊆ tailEdges m := fun _ he => he.1

theorem right_sub_tail (m : ℕ) : right m ⊆ tailEdges m := by
  intro e he
  have h := ((mem_right m e).mp he).1
  change (m : ℤ) ≤ e.1.1
  omega

theorem tail_cross (m : ℕ) (y z : ℤ) :
    ∃ ds, Allowed (tailEdges m) (m,y) ((m : ℤ)+6,z) ds := by
  obtain ⟨ds,h⟩ := reach_strip m y z
  exact ⟨ds, enlarge (S_sub_tail m) h⟩

theorem tail_end (m : ℕ) (z : ℤ) :
    ∃ ds, Allowed (tailEdges m) ((m : ℤ)+6,z) ((↑(2*m+6) : ℤ),0) ds := by
  obtain ⟨ds,h⟩ := reach_right m z
  exact ⟨_, enlarge (right_sub_tail m) (reverse_allowed h)⟩

theorem reach_tail (m : ℕ) (y : ℤ) :
    ∃ ds, Allowed (tailEdges m) (m,y) ((↑(2*m+6) : ℤ),0) ds := by
  obtain ⟨ds,h⟩ := tail_cross m y y
  obtain ⟨es,h'⟩ := tail_end m y
  exact ⟨_, append_allowed h h'⟩

theorem point_le_LB (m H : ℕ) (i : I H) (w : Sample) :
    point (2*m+6) w ≤ L m H i w + B m H i w := by
  unfold point
  rw [axis_scale]
  exact (passageTime_triangle _ (fun _ => le_max_left _ _) _ (m,ht H i) _).trans
    (add_le_add (le_restricted (reach_left m _) _) (le_restricted (reach_tail m _) _))

theorem B_le_CR (m H : ℕ) (i j : I H) (w : Sample) :
    B m H i w ≤ C m H i j w + R m H j w := by
  rw [R_eq]
  exact (restricted_triangle (tail_cross m (ht H i) (ht H j)) (tail_end m _) w).trans
    (add_le_add (enlarged_le (S_sub_tail m) (reach_strip m _ _) w)
      (reversed_le (right_sub_tail m) (reach_right m _) w))

theorem point_reflect (n : ℕ) (w : Sample) : point n (reflect n w) = point n w := by
  have h := mirror_restricted n (allowed_univ 0 (n,0)) w
  have h₀ : mirrorV n 0 = ((n : ℤ),0) := by simp [mirrorV]
  have h₁ : mirrorV n (n,0) = 0 := by simp [mirrorV]
  rw [Set.preimage_univ, h₀, h₁, restricted_univ, restricted_univ,
      passageTime_symm (weights w) (fun _ => le_max_left _ _)] at h
  unfold point
  rw [axis_scale]
  exact h.symm

end EdenMirror
