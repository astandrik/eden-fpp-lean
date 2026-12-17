import RectBound

/-! Effective error estimate for a single bounded rectangle. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenAxis EdenGammaPaths
open scoped Topology
noncomputable section
namespace EdenRect
set_option autoImplicit false
set_option maxHeartbeats 2400000
set_option maxRecDepth 8192
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

open Real

theorem edge_mean (e : Edge) :
    Integrable (fun w => weights w e) law ∧ (∫ w, weights w e ∂law) = 1 := by
  have mp : MeasurePreserving (fun w : Sample => w e) law (expMeasure 1) :=
    ⟨measurable_pi_apply _, exponentialProductLaw_environment.marginal e⟩
  have h : Integrable (fun x : ℝ => x) (expMeasure 1) := by
    simpa using OAI.CompanionFPP.integrable_exponential_pow 1
  have eq : (fun w => weights w e) =ᵐ[law] (fun w => w e) := by
    filter_upwards [ae_weights] with w hw
    simp only [hw]
  constructor
  · exact ((mp.integrable_comp h.aestronglyMeasurable).mpr h).congr eq.symm
  · rw [integral_congr_ae eq]
    have hm : AEStronglyMeasurable (fun x : ℝ => x)
        (Measure.map (fun w : Sample => w e) law) := by
      rw [mp.map_eq]
      exact h.aestronglyMeasurable
    rw [← integral_map mp.measurable.aemeasurable hm,mp.map_eq]
    simpa using OAI.CompanionFPP.integral_exponential_pow 1

theorem cost_mean (x : Vertex) (ds : List Step) :
    Integrable (fun w => pathCost (weights w) x ds) law ∧
    (∫ w, pathCost (weights w) x ds ∂law) = ds.length := by
  induction ds generalizing x with
  | nil => simp [pathCost]
  | cons d ds ih =>
    obtain ⟨i,e⟩ := edge_mean (d.edge x)
    obtain ⟨j,f⟩ := ih (x+d.delta)
    refine ⟨i.add j,?_⟩
    simp only [pathCost]
    rw [integral_add i j,e,f,List.length_cons]
    push_cast
    ring

theorem at_most_one (L : ℕ) (hl : 0 < L) : U L ≤ 1 := by
  have h := cost_mean 0 (List.replicate (2*L) Step.east)
  have le := integral_mono (trip_integrable L) h.1 (restricted_le_cost (straight L))
  refine (div_le_iff₀ (show 0 < 2*(L:ℝ) by positivity)).mpr ?_
  rw [h.2, List.length_replicate] at le
  simpa using le

theorem at_least_zero (L : ℕ) : 0 ≤ U L := by
  exact div_nonneg (integral_nonneg (restricted_nonneg (reach L))) (by positivity)

theorem log_quadratic {s : ℝ} (hs : 0 ≤ s) : s - s^2/2 ≤ log (1+s) := by
  let f (t : ℝ) := log (1+t) - t + t^2/2
  have step (t : ℝ) (ht : t ∈ Set.Ici 0) : HasDerivAt f (t^2/(1+t)) t := by
    have ht' : 0 ≤ t := ht
    have h₀ : 1+t ≠ 0 := by positivity
    have d := ((((hasDerivAt_id' t).const_add 1).log h₀).sub (hasDerivAt_id' t)).add
        (((hasDerivAt_id' t).pow 2).div_const 2)
    convert d using 1 <;> first | rfl | (field_simp; ring)
  have mono : MonotoneOn f (Set.Ici 0) := by
    apply monotoneOn_of_deriv_nonneg (convex_Ici _)
    · exact fun x hx => (step x hx).continuousAt.continuousWithinAt
    · exact fun x hx => (step x (interior_subset hx)).differentiableAt.differentiableWithinAt
    · intro x hx
      have h : 0 ≤ x := interior_subset hx
      rw [(step x h).deriv]
      positivity
  have e := mono (show (0:ℝ) ∈ Set.Ici 0 by simp) (Set.mem_Ici.mpr hs) hs
  simp [f] at e
  linarith

theorem error_bound {L : ℕ} (hl : 0 < L) {s : ℝ} (hs : 0 < s) :
    U L - s/2 - log (8*L) / (s*L) ≤ mu ∧ mu ≤ U L := by
  refine ⟨le_trans ?_ (rectangle_bound hl hs).1,upper hl⟩
  have t := mul_le_mul_of_nonneg_right (log_quadratic hs.le)
    (mul_nonneg (Nat.cast_nonneg (α := ℝ) L) (at_least_zero L))
  have b := mul_le_mul_of_nonneg_right (at_most_one L hl)
    (show 0 ≤ s^2*(L:ℝ)/2 by positivity)
  have k : 0 < s * (L:ℝ) := by positivity
  rw [sub_div,sub_le_sub_iff_right,le_div_iff₀ k]
  linarith

end EdenRect
#print axioms EdenRect.error_bound
#check EdenRect.error_bound
