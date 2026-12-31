import AxisBridge

/-! Erase repeated undirected edges without changing endpoints or leaving the allowed set. -/
open OAI.PlanarFPP
noncomputable section
namespace EdenGammaPaths

def bonds (p : Vertex) : List Step → List Edge
  | [] => []
  | d :: ds => d.edge p :: bonds (p + d.delta) ds

def Allowed (S : Set Edge) (x y : Vertex) (ds : List Step) : Prop :=
  x + displacement ds = y ∧ ∀ e ∈ bonds x ds, e ∈ S

def restricted (S : Set Edge) (x y : Vertex) (w : EdenAxis.Sample) : ℝ :=
  ⨅ d : {ds // Allowed S x y ds}, pathCost (EdenAxis.weights w) x d.val

theorem bonds_append (x : Vertex) (ds es : List Step) :
    bonds x (ds ++ es) = bonds x ds ++ bonds (x + displacement ds) es := by
  induction ds generalizing x with
  | nil => simp [bonds]
  | cons d ds ih => simp [bonds, ih, add_assoc]

theorem pathCost_bonds (w : Edge → ℝ) (x : Vertex) (ds : List Step) :
    pathCost w x ds = ((bonds x ds).map w).sum := by
  induction ds generalizing x with
  | nil => simp [bonds, pathCost]
  | cons d ds ih => simp [bonds, pathCost, ih]

theorem pathCost_finset {x : Vertex} {ds : List Step} (hn : (bonds x ds).Nodup)
    (w : Edge → ℝ) :
    pathCost w x ds = ∑ e ∈ (bonds x ds).toFinset, w e := by
  rw [pathCost_bonds, List.sum_toFinset _ hn]

private theorem edge_ends {p q : Vertex} {d f : Step} (h : f.edge q = d.edge p) :
    q = p ∨ q + f.delta = p := by
  rcases p with ⟨px,py⟩
  rcases q with ⟨qx,qy⟩
  cases d <;> cases f <;> simp [Step.edge, Step.delta, Prod.ext_iff] at h ⊢ <;> omega

private theorem split_bonds {x : Vertex} {ds : List Step} {e : Edge}
    (h : e ∈ bonds x ds) :
    ∃ l f r, ds = l ++ f :: r ∧ f.edge (x + displacement l) = e := by
  induction ds generalizing x with
  | nil => simp [bonds] at h
  | cons d ds ih =>
    rcases List.mem_cons.mp h with hd | h'
    · exact ⟨[], d, ds, rfl, by simpa using hd.symm⟩
    obtain ⟨l,f,r,hl,hf⟩ := ih h'
    exact ⟨d::l, f,r, by simp [hl], by simpa [add_assoc] using hf⟩

/-- A repeated first edge lets us retain a suffix of the shortened tail.
The retained suffix starts where the first edge starts, in either orientation. -/
theorem erase_bonds (x : Vertex) (ds : List Step) :
    ∃ es, x + displacement es = x + displacement ds ∧
      (bonds x es).Nodup ∧ (bonds x es).Sublist (bonds x ds) := by
  induction ds generalizing x with
  | nil => exact ⟨[], rfl, List.nodup_nil, List.Sublist.refl _⟩
  | cons d ds ih =>
    obtain ⟨ys,hy,hn,hs⟩ := ih (x + d.delta)
    by_cases hm : d.edge x ∈ bonds (x + d.delta) ys
    · obtain ⟨l,f,r,rfl,hf⟩ := split_bonds hm
      rw [bonds_append] at hn hs
      rw [displacement_append, ← add_assoc] at hy
      have sub : (bonds (x + d.delta + displacement l) (f :: r)).Sublist
          (bonds (x + d.delta) l ++ bonds (x + d.delta + displacement l) (f :: r)) :=
        List.sublist_append_right _ _
      have hn' := hn.sublist sub
      have hs' := (sub.trans hs).cons (d.edge x)
      rw [displacement_cons, ← add_assoc]
      rcases edge_ends hf with h | h
      · rw [h] at hn' hs' hy
        exact ⟨f::r, hy, hn', hs'⟩
      · rw [bonds] at hn' hs'
        rw [displacement_cons, ← add_assoc, h] at hy
        rw [h] at hn' hs'
        exact ⟨r, hy, (List.nodup_cons.mp hn').2,
          (List.sublist_cons_of_sublist _ (List.Sublist.refl _)).trans hs'⟩
    · exact ⟨d::ys, by simpa [add_assoc] using hy,
        List.nodup_cons.mpr ⟨hm,hn⟩, hs.cons_cons _⟩

theorem simplify_route {S : Set Edge} {x y : Vertex} {ds : List Step}
    (h : Allowed S x y ds) :
    ∃ es, Allowed S x y es ∧ (bonds x es).Nodup ∧
      (bonds x es).Sublist (bonds x ds) ∧
      ∀ w : Edge → ℝ, (∀ e, 0 ≤ w e) → pathCost w x es ≤ pathCost w x ds := by
  obtain ⟨es,he,hn,hs⟩ := erase_bonds x ds
  refine ⟨es, ⟨he.trans h.1, fun e he' => h.2 e (hs.subset he')⟩, hn, hs, ?_⟩
  intro w hw
  rw [pathCost_bonds, pathCost_bonds]
  apply (hs.map w).sum_le_sum
  intro a ha
  obtain ⟨e,_,rfl⟩ := List.mem_map.mp ha
  exact hw e

theorem restricted_nonneg {S : Set Edge} {x y : Vertex} (h : ∃ ds, Allowed S x y ds)
    (w : EdenAxis.Sample) : 0 ≤ restricted S x y w := by
  let _ : Nonempty {ds // Allowed S x y ds} := nonempty_subtype.mpr h
  exact le_ciInf fun _ => pathCost_nonneg (fun _ => le_max_left _ _) _ _

theorem restricted_le_cost {S : Set Edge} {x y : Vertex} {ds : List Step}
    (h : Allowed S x y ds) (w : EdenAxis.Sample) :
    restricted S x y w ≤ pathCost (EdenAxis.weights w) x ds := by
  refine ciInf_le ?_ (⟨ds,h⟩ : {ds // Allowed S x y ds})
  refine ⟨0, ?_⟩
  rintro _ ⟨d,rfl⟩
  exact pathCost_nonneg (fun _ => le_max_left _ _) x d.val

theorem allowed_univ (x y : Vertex) : ∃ ds, Allowed Set.univ x y ds := by
  obtain ⟨ds,h⟩ := exists_path x y
  exact ⟨ds, h, fun _ _ => Set.mem_univ _⟩

theorem restricted_univ (x y : Vertex) (w : EdenAxis.Sample) :
    restricted Set.univ x y w = passageTime (EdenAxis.weights w) x y := by
  let _ : Nonempty {ds // Allowed Set.univ x y ds} :=
    nonempty_subtype.mpr (allowed_univ x y)
  apply le_antisymm
  · apply le_csInf (path_costs_nonempty _ x y)
    rintro _ ⟨ds,h,rfl⟩
    exact restricted_le_cost ⟨h, fun _ _ => Set.mem_univ _⟩ w
  · apply le_ciInf
    exact fun d => passageTime_le_cost _ (fun _ => le_max_left _ _) _ _ d.val d.property.1

end EdenGammaPaths
