import T2Height

/-! Any path reaching an endpoint beyond a horizontal boundary meets
the boundary. The argument works even if neither infimum is attained. -/
noncomputable section
namespace EdenTails
open OAI.PlanarFPP MeasureTheory Filter Set EdenAxis
local instance : IsProbabilityMeasure EdenAxis.law := exponentialProductLaw_environment.probability
set_option maxHeartbeats 2400000
set_option maxRecDepth 8192

theorem cross_path (w : Sample) (y : ℤ) (p : Vertex) (ds : List Step)
    (between : (p.2 ≤ y ∧ y ≤ (p + displacement ds).2) ∨
               ((p + displacement ds).2 ≤ y ∧ y ≤ p.2)) :
    ∃ x : ℤ, passageTime (weights w) p (x,y) ≤ pathCost (weights w) p ds := by
  have hw : ∀ e, 0 ≤ weights w e := fun _ ↦ le_max_left ..
  induction ds generalizing p with
  | nil =>
    simp only [displacement_nil,add_zero] at between
    have e : y = p.2 := by omega
    refine ⟨p.1, ?_⟩
    rw [e,Prod.mk.eta,passageTime_self _ hw]
    exact le_rfl
  | cons d ds ih =>
    by_cases h : y = p.2
    · refine ⟨p.1, ?_⟩
      rw [h,Prod.mk.eta,passageTime_self _ hw]
      exact pathCost_nonneg hw _ _
    rw [displacement_cons,← add_assoc] at between
    have step : -1 ≤ d.delta.2 ∧ d.delta.2 ≤ 1 := by cases d <;> decide
    have next : (p+d.delta).2 = p.2 + d.delta.2 := rfl
    obtain ⟨x,le⟩ := ih (p+d.delta) (by omega)
    refine ⟨x, (passageTime_triangle _ hw p (p+d.delta) (x,y)).trans ?_⟩
    have one := passageTime_le_cost _ hw p (p+d.delta) [d] (by simp)
    simpa only [pathCost,add_zero] using add_le_add one le

theorem row_le_point (w : Sample) (x y b : ℤ)
    (between : (0 ≤ b ∧ b ≤ y) ∨ (y ≤ b ∧ b ≤ 0)) :
    (⨅ i : ℤ, passageTime (weights w) 0 (i,b)) ≤ passageTime (weights w) 0 (x,y) := by
  apply le_csInf (path_costs_nonempty ..)
  rintro _ ⟨ds,endAt,rfl⟩
  have h := cross_path w b 0 ds (by rw [endAt]; exact between)
  obtain ⟨i,hi⟩ := h
  refine le_trans (ciInf_le ?_ i) hi
  refine ⟨0, ?_⟩
  rintro _ ⟨_,rfl⟩
  exact passageTime_nonneg _ (fun _ ↦ le_max_left ..) _ _

theorem height_of_hit {w : Sample} {x y : ℤ} {H : ℕ} {t : ℝ}
    (hit : passageTime (weights w) 0 (x,y) ≤ t) (high : (H:ℤ) ≤ |y|) :
    (⨅ i : ℤ, passageTime (weights w) 0 (i,(H:ℤ))) ≤ t ∨
    (⨅ i : ℤ, passageTime (weights w) 0 (i,-(H:ℤ))) ≤ t := by
  rcases le_total 0 y with hy|hy
  · rw [abs_of_nonneg hy] at high
    exact .inl ((row_le_point w x y _ (.inl ⟨by omega,high⟩)).trans hit)
  · rw [abs_of_nonpos hy] at high
    exact .inr ((row_le_point w x y _ (.inr ⟨by omega,by omega⟩)).trans hit)

theorem any_height_early (H : ℕ) (t : ℝ) :
    EdenAxis.law.real {w | ∃ x y : ℤ, (H:ℤ) ≤ |y| ∧ passageTime (weights w) 0 (x,y) ≤ t} ≤
      2 * Real.exp (13728496/10000000*t - (H:ℝ)*Real.log (100/59)) := by
  refine le_trans (measureReal_mono ?_) (height_early H t)
  rintro w ⟨x,y,h,le⟩
  exact height_of_hit le h

end EdenTails
end

#check EdenTails.height_of_hit
#check EdenTails.any_height_early
#print axioms EdenTails.row_le_point
#print axioms EdenTails.height_of_hit
#print axioms EdenTails.any_height_early
