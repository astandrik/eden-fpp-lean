import MirrorReach

/-! Truncation at the first visit to x = m. No minimizer for a line or an
endpoint is required. The excluded event is the one in EdenTails.any_height_early. -/
open OAI.PlanarFPP EdenAxis EdenGammaPaths
noncomputable section
namespace EdenMirror

theorem first_hit (m : ℕ) (w : Sample) (p : Vertex) (ds : List Step)
    (h₀ : p.1 ≤ (m : ℤ)) (h₁ : (m : ℤ) ≤ (p + displacement ds).1) :
    ∃ (y : ℤ) (es : List Step), Allowed (left m) p (m,y) es ∧
      pathCost (weights w) p es ≤ pathCost (weights w) p ds := by
  have hn : ∀ e, 0 ≤ weights w e := fun _ => le_max_left _ _
  induction ds generalizing p with
  | nil =>
    rw [displacement_nil, add_zero] at h₁
    exact ⟨p.2, [], ⟨by simp [Prod.ext_iff, le_antisymm h₀ h₁], by simp [bonds]⟩, le_rfl⟩
  | cons d ds ih =>
    rcases h₀.eq_or_lt with hp | hp
    · exact ⟨p.2, [], ⟨by simp [Prod.ext_iff, hp], by simp [bonds]⟩,
        pathCost_nonneg hn p (d::ds)⟩
    have hstep : d.delta.1 ≤ 1 := by cases d <;> decide
    have hnext : (p + d.delta).1 ≤ (m : ℤ) := by
      change p.1 + d.delta.1 ≤ (m : ℤ)
      omega
    rw [displacement_cons, ← add_assoc] at h₁
    obtain ⟨y, es, he, hc⟩ := ih (p + d.delta) hnext h₁
    have hfirst : d.edge p ∈ left m := by
      cases d <;> simp [left, Step.edge] <;> omega
    refine ⟨y,d::es,⟨?_,?_⟩,?_⟩
    · rw [displacement_cons, ← add_assoc]
      exact he.1
    · intro e h
      rw [bonds, List.mem_cons] at h
      exact h.elim (fun h' => h' ▸ hfirst) (he.2 e)
    · rw [pathCost, pathCost]
      exact add_le_add_right hc _

theorem U_le (m H : ℕ) (i : I H) (w : Sample) : U m H w ≤ L m H i w := by
  apply ciInf_le _ i
  refine ⟨0,?_⟩
  rintro _ ⟨j,rfl⟩
  exact restricted_nonneg (reach_left m _) w

theorem line_le_U (m H : ℕ) (w : Sample) : line m w ≤ U m H w := by
  apply le_ciInf
  intro i
  refine le_trans (ciInf_le ?_ (ht H i)) (le_restricted (reach_left m _) w)
  refine ⟨0,?_⟩
  rintro _ ⟨j,rfl⟩
  exact passageTime_nonneg _ (fun _ => le_max_left _ _) _ _

theorem min_U_eq (m H : ℕ) (w : Sample) (t : ℝ)
    (outside : ¬ ∃ x y : ℤ, (H : ℤ) ≤ |y| ∧ passageTime (weights w) 0 (x,y) ≤ t) :
    min t (U m H w) = min t (line m w) := by
  apply le_antisymm _ (min_le_min_left t (line_le_U m H w))
  apply le_min (min_le_left _ _)
  apply le_ciInf
  intro z
  apply le_csInf (path_costs_nonempty _ _ _)
  rintro _ ⟨ds,hd,rfl⟩
  rcases le_total t (pathCost (weights w) 0 ds) with h | h
  · exact (min_le_left _ _).trans h
  obtain ⟨y, es, hallowed, hc⟩ := first_hit m w 0 ds (by simp) (by rw [hd])
  have small : |y| < (H : ℤ) := by
    apply lt_of_not_ge
    intro hy
    exact outside ⟨m, y, hy, (passageTime_le_cost _ (fun _ => le_max_left _ _)
      _ _ es hallowed.1).trans (hc.trans h)⟩
  obtain ⟨i,rfl⟩ := ht_surjective small.le
  exact (min_le_right _ _).trans ((U_le m H i w).trans
    ((restricted_le_cost hallowed w).trans hc))

end EdenMirror
