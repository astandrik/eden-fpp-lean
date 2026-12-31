import EdenCommon

/-!
The field here is indexed by the actual undirected edges of the simple graph
with taxicab adjacency on ℤ². Its passage time is the infimum of costs of all
walks with the prescribed endpoints. We verify the change of edge coordinates
for every field, before making probability statements.
-/

open MeasureTheory ProbabilityTheory Filter OAI OAI.CompanionFPP
open scoped Topology
noncomputable section
namespace EdenWalk
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 8192

abbrev Field := lattice.edgeSet → ℝ

def law : Measure Field := Measure.infinitePi (fun _ : lattice.edgeSet ↦ expMeasure 1)

def time (w : Field) (q : Vertex) : ℝ :=
  sInf (Set.range fun p : lattice.Walk (0, 0) q ↦ pathCost w p)

def point (n : ℕ) (w : Field) : ℝ := time w (n, 0)
def line (n : ℕ) (w : Field) : ℝ := ⨅ k : ℤ, time w (n, k)

theorem adjacent (x y : Vertex) :
    lattice.Adj x y ↔ |x.1 - y.1| + |x.2 - y.2| = 1 := Iff.rfl

def coordinates : EdenCommon.Field ≃ᵐ Field where
  toFun := PlanarFPP.companionWeights
  invFun := fun w e ↦ w (PlanarFPP.companionEdge e)
  left_inv := by
    intro w
    funext e
    exact PlanarFPP.companionWeights_edge w e
  right_inv := by
    intro w
    funext e
    obtain ⟨d, rfl⟩ := PlanarFPP.companionEdge_surjective e
    exact PlanarFPP.companionWeights_edge (fun b ↦ w (PlanarFPP.companionEdge b)) d
  measurable_toFun := PlanarFPP.measurable_companionWeights EdenCommon.one_law.measurable
  measurable_invFun := measurable_pi_iff.mpr fun e ↦ measurable_pi_apply _

theorem law_map : Measure.map coordinates EdenCommon.P = law :=
  EdenCommon.one_law.companionLaw

theorem probability : IsProbabilityMeasure law := by
  rw [← law_map]
  let _ := EdenCommon.one_law.probability
  exact Measure.isProbabilityMeasure_map coordinates.measurable.aemeasurable

theorem time_eq (w : EdenCommon.Field) (q : Vertex) :
    time (coordinates w) q = EdenCommon.reach w q :=
  PlanarFPP.companion_passageTime_eq w 0 q

theorem point_eq (n : ℕ) (w : EdenCommon.Field) :
    point n (coordinates w) = EdenCommon.T n w := time_eq w _

theorem line_eq (n : ℕ) (w : EdenCommon.Field) :
    line n (coordinates w) = EdenCommon.L n w := by
  unfold line EdenCommon.L
  exact iInf_congr (fun k ↦ time_eq w _)

theorem pair (n : ℕ) (u : ℝ → ℝ → Prop) :
    law.real {w | u (line n w) (point n w)} =
      EdenCommon.P.real {w | u (EdenCommon.L n w) (EdenCommon.T n w)} := by
  have sets : coordinates ⁻¹' {w | u (line n w) (point n w)} =
      {w | u (EdenCommon.L n w) (EdenCommon.T n w)} := by
    ext w
    change u (line n (coordinates w)) (point n (coordinates w)) ↔
      u (EdenCommon.L n w) (EdenCommon.T n w)
    rw [line_eq, point_eq]
  unfold Measure.real
  rw [← law_map, coordinates.map_apply, sets]

theorem mean (n : ℕ) :
    (∫ w, point n w ∂law) = ∫ w, EdenCommon.T n w ∂EdenCommon.P := by
  rw [← law_map, integral_map_equiv]
  simp only [point_eq]

theorem absolute (n : ℕ) (c : ℝ) :
    (∫ w, |point n w / n - c| ∂law) =
      ∫ w, |EdenCommon.T n w / n - c| ∂EdenCommon.P := by
  rw [← law_map, integral_map_equiv]
  simp only [point_eq]

theorem limit_iff (c : ℝ) :
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ point n w / n) atTop (𝓝 c)) ↔ EdenCommon.Limit c := by
  rw [← law_map, ← coordinates.map_ae, Filter.eventually_map]
  simp only [point_eq, EdenCommon.Limit]

theorem minima :
    ∀ᵐ w ∂law, ∀ q : Vertex, ∃ p : lattice.Walk (0, 0) q,
      p.IsPath ∧ pathCost w p = time w q := by
  filter_upwards [show ∀ᵐ w ∂law, ∀ x y : Vertex,
    ∃ p : lattice.Walk x y, p.IsPath ∧ pathCost w p = passageTime w x y
    from geodesics_exist] with w h
  exact h (0, 0)

theorem point_integrable (n : ℕ) : Integrable (point n) law :=
  integrable_passageTime _ _

theorem line_measurable (n : ℕ) : Measurable (line n) :=
  Measurable.iInf (fun j : ℤ ↦ measurable_passageTime (0, 0) ((n : ℤ), j))

theorem line_integrable (n : ℕ) : Integrable (line n) law := by
  apply (point_integrable n).mono' (line_measurable n).aestronglyMeasurable
  filter_upwards [show ∀ᵐ w ∂law, ∀ e, 0 < w e from all_edge_weights_positive] with w hw
  have nonneg (k : ℤ) : 0 ≤ time w (n, k) :=
    passageTime_nonneg w (fun e ↦ (hw e).le) (lattice_walk (0, 0) (n, k))
  have lb : 0 ≤ line n w := le_ciInf nonneg
  rw [Real.norm_eq_abs, abs_of_nonneg lb]
  exact ciInf_le ⟨0, Set.forall_mem_range.mpr nonneg⟩ 0

/-- On a single full-measure set, the first passage to each vertical line
is attained by a finite simple path. No compactness of the full line is assumed. -/
theorem line_minima :
    ∀ᵐ w ∂law, ∀ n : ℕ, ∃ j : ℤ, ∃ p : lattice.Walk (0, 0) ((n : ℤ), j),
      p.IsPath ∧ pathCost w p = time w (n, j) ∧ time w (n, j) = line n w := by
  classical
  change ∀ᵐ w ∂environmentLaw, _
  filter_upwards [geodesics_exist, bounded_cost_path_lengths] with w hmin hb
  intro n
  obtain ⟨m, hm⟩ := exists_nat_gt (time w (n, 0))
  obtain ⟨R, hR⟩ := hb (0, 0) m
  let S : Finset (Σ z : Vertex, lattice.Walk (0, 0) z) :=
    (Finset.range R).biUnion fun i ↦ startingWalks i (0, 0)
  let C : Set ℝ := {r | ∃ k : ℤ, time w (n, k) ≤ (m : ℝ) ∧ r = time w (n, k)}
  have hf : C.Finite := by
    apply (S.image (fun q ↦ pathCost w q.2)).finite_toSet.subset
    rintro r ⟨k, hk, rfl⟩
    obtain ⟨p, hp, hcost⟩ := hmin (0, 0) (n, k)
    refine Finset.mem_image.mpr ⟨⟨(n, k), p⟩, ?_, hcost⟩
    have hlen := hR _ p hp (hcost.le.trans hk)
    exact Finset.mem_biUnion.mpr
      ⟨p.length, Finset.mem_range.mpr hlen, trail_mem_starting p hp.isTrail⟩
  have hn : C.Nonempty := ⟨time w (n, 0), 0, hm.le, rfl⟩
  obtain ⟨c, hc, least⟩ := Set.exists_min_image C id hf hn
  obtain ⟨j, hj, rfl⟩ := hc
  have lower (k : ℤ) : time w (n, j) ≤ time w (n, k) := by
    by_cases h : time w (n, k) ≤ (m : ℝ)
    · exact least _ ⟨k, h, rfl⟩
    · exact hj.trans (le_of_not_ge h)
  obtain ⟨p, hp, hcost⟩ := hmin (0, 0) (n, j)
  exact ⟨j, p, hp, hcost, le_antisymm (le_ciInf lower)
    (ciInf_le ⟨time w (n, j), Set.forall_mem_range.mpr lower⟩ j)⟩

end EdenWalk
end

#print axioms EdenWalk.adjacent
#print axioms EdenWalk.coordinates
#print axioms EdenWalk.law_map
#print axioms EdenWalk.probability
#print axioms EdenWalk.time_eq
#print axioms EdenWalk.point_eq
#print axioms EdenWalk.line_eq
#print axioms EdenWalk.pair
#print axioms EdenWalk.mean
#print axioms EdenWalk.absolute
#print axioms EdenWalk.limit_iff
#print axioms EdenWalk.minima
#print axioms EdenWalk.point_integrable
#print axioms EdenWalk.line_measurable
#print axioms EdenWalk.line_integrable
#print axioms EdenWalk.line_minima
