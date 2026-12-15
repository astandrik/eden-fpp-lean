import StripBridge
import StripSeven
import GammaStatic

/-! The seven-column crossing estimate on the original Exp(1) environment.
The bound is uniform in the edge-cost cap, which is removed by dominated
convergence using an independently proved integrability theorem. -/
noncomputable section
namespace EdenStrip
open OAI.PlanarFPP MeasureTheory Filter EdenAxis EdenMirror EdenGammaPaths
open scoped Topology
local instance : IsProbabilityMeasure EdenAxis.law := exponentialProductLaw_environment.probability
set_option maxHeartbeats 2600000
set_option maxRecDepth 8192

theorem single_limit (A : Set Edge) (x q : Vertex) (route : ∃ ds, Allowed A x q ds) :
    Tendsto (fun N : ℕ ↦ Static.av A q N {x}) atTop
      (𝓝 (∫ w, restricted A x q w ∂EdenAxis.law)) := by
  refine tendsto_integral_of_dominated_convergence (restricted A x q)
    (fun N ↦ (Static.measurable_cost A q N {x}).aestronglyMeasurable)
    ((restricted_moments A x q route).integrable) ?_ ?_
  · intro N
    filter_upwards with w
    have le : 0 ≤ Static.cost A q N {x} w := Static.nonneg w
    rw [Real.norm_eq_abs,abs_of_nonneg le,Static.singleton route]
    exact min_le_right ..
  · filter_upwards with w
    apply tendsto_nhds_of_eventually_eq
    filter_upwards [(tendsto_natCast_atTop_atTop (R := ℝ)).eventually
      (eventually_ge_atTop (restricted A x q w))] with N hN
    rw [Static.singleton route,min_eq_right hN]

theorem expected_precise (m : ℕ) (i j : ℤ) :
    (∫ w, restricted (S m) (m,i) ((m:ℤ)+6,j) w ∂EdenAxis.law) ≤
      69954419/10000000 + 5143270/10000000 * |(i:ℝ) - j| := by
  refine le_of_tendsto (single_limit (S m) _ _ (reach_strip m i j))
    (Eventually.of_forall fun N ↦ ?_)
  exact precise m i j _ (Static.strip_obeys m ((m:ℤ)+6,j) N)
    (fun _ h ↦ Static.av_target _ _ _ h)

theorem expected (m H : ℕ) (i j : EdenMirror.I H) :
    (∫ w, EdenMirror.C m H i j w ∂EdenAxis.law) ≤
      7 + 5144/10000 * |(EdenMirror.ht H i : ℝ) - EdenMirror.ht H j| := by
  refine (expected_precise m (ht H i) (ht H j)).trans ?_
  exact add_le_add (by norm_num) (mul_le_mul_of_nonneg_right (by norm_num) (abs_nonneg _))

end EdenStrip
end

#check EdenStrip.expected
#check EdenStrip.expected_precise
#print axioms EdenStrip.single_limit
#print axioms EdenStrip.expected_precise
#print axioms EdenStrip.expected
