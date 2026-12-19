import MirrorDefs

/-! Concrete admissible routes. The left side also works at m = 0: first go
one step west, change height at x = -1 and then proceed east. -/
open OAI.PlanarFPP EdenAxis EdenGammaPaths
noncomputable section
namespace EdenMirror

theorem append_allowed {A : Set Edge} {p q r : Vertex} {ds es : List Step}
    (h : Allowed A p q ds) (k : Allowed A q r es) : Allowed A p r (ds ++ es) := by
  constructor
  · rw [displacement_append, ← add_assoc, h.1, k.1]
  · intro e he
    rw [bonds_append, h.1, List.mem_append] at he
    exact he.elim (h.2 e) (k.2 e)

theorem vertical_allowed {A : Set Edge} {x : ℤ} (h : ∀ y, ((x,y), true) ∈ A)
    (y z : ℤ) : Allowed A (x,y) (x,z) (vertical (z - y)) := by
  have rep (d : Step) (hd : d = .north ∨ d = .south) (n : ℕ) (k : ℤ) :
      ∀ e ∈ bonds (x,k) (List.replicate n d), e ∈ A := by
    induction n generalizing k with
    | zero => simp [bonds]
    | succ n ih =>
      intro e he
      rw [List.replicate_succ, bonds, List.mem_cons] at he
      rcases he with rfl | he
      · rcases hd with rfl | rfl
        · exact h _
        · simpa [Step.edge] using h (k + -1)
      · rcases hd with rfl | rfl
        · simpa [Step.delta] using (ih (k + 1) e)
            (by simpa [Step.delta] using he)
        · simpa [Step.delta] using (ih (k + -1) e)
            (by simpa [Step.delta] using he)
  constructor
  · rw [displacement_vertical]
    ext <;> simp
  · unfold vertical
    split
    · exact rep _ (Or.inl rfl) _ _
    · exact rep _ (Or.inr rfl) _ _

theorem east_allowed {A : Set Edge} (x y : ℤ) (n : ℕ)
    (h : ∀ j : ℤ, x ≤ j → j < x + n → ((j,y), false) ∈ A) :
    Allowed A (x,y) (x + n,y) (List.replicate n Step.east) := by
  induction n generalizing x with
  | zero => simp [Allowed, bonds]
  | succ n ih =>
    have ha : Allowed A (x,y) (x+1,y) [.east] := by
      constructor
      · simp [Step.delta]
      · simpa [bonds, Step.edge] using h x le_rfl (by omega)
    have hb := ih (x+1) (fun j hj hj' => h j (by omega) (by omega))
    rw [List.replicate_succ, show x + (↑(n+1) : ℤ) = x + 1 + n by omega]
    exact append_allowed ha hb

theorem reach_left (m : ℕ) (y : ℤ) : ∃ ds, Allowed (left m) 0 (m,y) ds := by
  have h₁ : Allowed (left m) 0 (-1,0) [.west] := by
    simp [Allowed, left, bonds, Step.delta, Step.edge]
    omega
  have h₂ := vertical_allowed (A := left m) (x := -1) (fun _ => by
    change (-1 : ℤ) < (m : ℤ)
    omega) 0 y
  have h₃ := east_allowed (A := left m) (-1) y (m+1) (fun j _ hj' => by
    change j < (m : ℤ)
    omega)
  rw [show (-1 : ℤ) + ↑(m+1) = m by omega] at h₃
  exact ⟨_, append_allowed h₁ (append_allowed h₂ h₃)⟩

theorem reach_strip (m : ℕ) (y z : ℤ) :
    ∃ ds, Allowed (S m) (m,y) ((m : ℤ) + 6,z) ds := by
  have h₁ := vertical_allowed (A := S m) (x := m) (fun _ => by
    simp [S]) y z
  have h₂ := east_allowed (A := S m) m z 6 (fun j hj hj' =>
    ⟨hj,by change j ≤ (m : ℤ) + 6; omega,fun _ => hj'⟩)
  exact ⟨_, append_allowed h₁ h₂⟩

theorem le_restricted {A : Set Edge} {p q : Vertex} (ha : ∃ ds, Allowed A p q ds)
    (w : Sample) : passageTime (weights w) p q ≤ restricted A p q w := by
  let _ : Nonempty {ds // Allowed A p q ds} := nonempty_subtype.mpr ha
  exact le_ciInf fun d => passageTime_le_cost _ (fun _ => le_max_left _ _) p q d.val d.property.1

theorem restricted_triangle {A : Set Edge} {p q r : Vertex}
    (hpq : ∃ ds, Allowed A p q ds) (hqr : ∃ ds, Allowed A q r ds)
    (w : Sample) : restricted A p r w ≤ restricted A p q w + restricted A q r w := by
  let _ : Nonempty {ds // Allowed A p q ds} := nonempty_subtype.mpr hpq
  let _ : Nonempty {ds // Allowed A q r ds} := nonempty_subtype.mpr hqr
  apply sub_le_iff_le_add.mp
  apply le_ciInf
  intro d
  rw [sub_le_iff_le_add, add_comm]
  apply sub_le_iff_le_add.mp
  apply le_ciInf
  intro f
  have h := restricted_le_cost (append_allowed d.property f.property) w
  rw [pathCost_append, d.property.1, add_comm] at h
  exact sub_le_iff_le_add.mpr h

theorem ht_range (H : ℕ) (i : I H) : -(H : ℤ) ≤ ht H i ∧ ht H i ≤ H := by
  have hi := i.isLt
  unfold ht
  omega

theorem ht_surjective {H : ℕ} {y : ℤ} (h : |y| ≤ (H : ℤ)) : ∃ i : I H, ht H i = y := by
  obtain ⟨ha,hb⟩ := abs_le.mp h
  exact ⟨⟨(y + H).toNat, by omega⟩, by unfold ht; simp; omega⟩

end EdenMirror
