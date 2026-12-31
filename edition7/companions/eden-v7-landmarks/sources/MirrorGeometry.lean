import MirrorReach

/-! Reflect whole paths, including the one-unit offset for a horizontal edge.
The final comparison uses triangle inequalities, so an optimal route need not exist. -/
open OAI.PlanarFPP EdenAxis EdenGammaPaths
noncomputable section
namespace EdenMirror

def right (m : ℕ) : Set Edge := mirrorEdge (2*m+6) ⁻¹' left m

theorem mirror_involutive (n : ℕ) : Function.Involutive (mirrorEdge n) := by
  rintro ⟨⟨a,b⟩,u⟩
  cases u <;> simp [mirrorEdge]
  omega

theorem reflect_twice (n : ℕ) (w : Sample) : reflect n (reflect n w) = w := by
  funext e
  simp only [reflect, mirror_involutive n e]

theorem mem_right (m : ℕ) (e : Edge) :
    e ∈ right m ↔ (m : ℤ) + 6 ≤ e.1.1 ∧ (e.2 = true → (m : ℤ) + 6 < e.1.1) := by
  rcases e with ⟨⟨a,b⟩,u⟩
  cases u <;> simp [right, mirrorEdge, left] <;> omega

def mirrorV (n : ℕ) (p : Vertex) : Vertex := ((n : ℤ) - p.1, p.2)
def mirrorD : Step → Step
  | .east => .west
  | .west => .east
  | .north => .north
  | .south => .south

theorem mirror_delta (n : ℕ) (p : Vertex) (d : Step) :
    mirrorV n p + (mirrorD d).delta = mirrorV n (p + d.delta) := by
  cases d <;> simp [mirrorD, mirrorV, Step.delta] <;> omega

theorem mirror_bond (n : ℕ) (p : Vertex) (d : Step) :
    (mirrorD d).edge (mirrorV n p) = mirrorEdge n (d.edge p) := by
  cases d <;> simp [mirrorD, Step.edge, mirrorV, mirrorEdge] <;> omega

theorem mirror_disp (n : ℕ) (p : Vertex) (ds : List Step) :
    mirrorV n p + displacement (ds.map mirrorD) = mirrorV n (p + displacement ds) := by
  induction ds generalizing p with
  | nil => simp
  | cons d ds ih =>
    rw [List.map_cons, displacement_cons, displacement_cons, ← add_assoc, mirror_delta,
      ih, ← add_assoc]

theorem mirror_bonds (n : ℕ) (p : Vertex) (ds : List Step) :
    bonds (mirrorV n p) (ds.map mirrorD) = (bonds p ds).map (mirrorEdge n) := by
  induction ds generalizing p with
  | nil => rfl
  | cons d ds ih =>
    rw [List.map_cons, bonds, bonds, List.map_cons, mirror_delta, mirror_bond, ih]

theorem mirror_cost (n : ℕ) (p : Vertex) (ds : List Step) (w : Sample) :
    pathCost (weights w) (mirrorV n p) (ds.map mirrorD) =
      pathCost (weights (reflect n w)) p ds := by
  rw [pathCost_bonds, pathCost_bonds, mirror_bonds, List.map_map]
  rfl

theorem mirror_allowed {A : Set Edge} {p q : Vertex} {ds : List Step} (n : ℕ)
    (ha : Allowed A p q ds) :
    Allowed (mirrorEdge n ⁻¹' A) (mirrorV n p) (mirrorV n q) (ds.map mirrorD) := by
  constructor
  · rw [mirror_disp, ha.1]
  · intro e he
    rw [mirror_bonds] at he
    obtain ⟨a,h,rfl⟩ := List.mem_map.mp he
    change mirrorEdge n (mirrorEdge n a) ∈ A
    rw [mirror_involutive n a]
    exact ha.2 _ h

theorem mirror_restricted_le {A : Set Edge} {p q : Vertex} (n : ℕ)
    (ha : ∃ ds, Allowed A p q ds) (w : Sample) :
    restricted (mirrorEdge n ⁻¹' A) (mirrorV n p) (mirrorV n q) w ≤
      restricted A p q (reflect n w) := by
  let _ : Nonempty {ds // Allowed A p q ds} := nonempty_subtype.mpr ha
  apply le_ciInf
  intro d
  exact (restricted_le_cost (mirror_allowed n d.property) w).trans
    (mirror_cost n p d.val w).le

theorem mirror_restricted {A : Set Edge} {p q : Vertex} (n : ℕ)
    (ha : ∃ ds, Allowed A p q ds) (w : Sample) :
    restricted (mirrorEdge n ⁻¹' A) (mirrorV n p) (mirrorV n q) w =
      restricted A p q (reflect n w) := by
  refine le_antisymm (mirror_restricted_le n ha w) ?_
  obtain ⟨ds, hd⟩ := ha
  have h := mirror_restricted_le n ⟨_, mirror_allowed n hd⟩ (reflect n w)
  have he : mirrorEdge n ⁻¹' (mirrorEdge n ⁻¹' A) = A := by
    ext e
    simp only [Set.mem_preimage, mirror_involutive n e]
  have hv (r : Vertex) : mirrorV n (mirrorV n r) = r := by simp [mirrorV]
  rwa [hv, hv, he, reflect_twice] at h

theorem mirror_left (m : ℕ) (y : ℤ) :
    mirrorV (2*m+6) (m,y) = ((m : ℤ)+6,y) := by
  simp [mirrorV]
  omega

theorem mirror_source (m : ℕ) :
    mirrorV (2*m+6) 0 = ((↑(2*m+6) : ℤ),0) := by simp [mirrorV]

theorem reach_right (m : ℕ) (y : ℤ) :
    ∃ ds, Allowed (right m) ((↑(2*m+6) : ℤ),0) ((m : ℤ)+6,y) ds := by
  obtain ⟨ds,h⟩ := reach_left m y
  have h' := mirror_allowed (2*m+6) h
  rw [mirror_source, mirror_left] at h'
  exact ⟨_, h'⟩

theorem R_eq (m H : ℕ) (j : I H) :
    R m H j = restricted (right m) ((↑(2*m+6) : ℤ),0) ((m : ℤ)+6,ht H j) := by
  funext w
  have h := mirror_restricted (2*m+6) (reach_left m (ht H j)) w
  rw [mirror_source, mirror_left] at h
  exact h.symm

theorem point_le (m H : ℕ) (i j : I H) (w : Sample) :
    point (2*m+6) w ≤ L m H i w + R m H j w + C m H i j w := by
  have hn : ∀ e, 0 ≤ weights w e := fun _ => le_max_left _ _
  unfold point
  rw [axis_scale, R_eq, add_right_comm]
  refine (passageTime_triangle _ hn _ ((m : ℤ)+6,ht H j) _).trans (add_le_add ?_ ?_)
  · refine (passageTime_triangle _ hn _ (m,ht H i) _).trans
      (add_le_add (le_restricted (reach_left m _) _) (le_restricted (reach_strip m _ _) _))
  · rw [passageTime_symm _ hn]
    exact le_restricted (reach_right m _) _

end EdenMirror
