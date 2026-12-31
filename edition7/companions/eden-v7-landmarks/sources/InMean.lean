import EdenCommon
import AxisBridge

/-! From the almost sure and the mean-time limits to convergence in L¹.
The argument uses the bounded overlap min(X, μ); it needs no uniform
integrability assumption. -/
open OAI OAI.PlanarFPP Filter MeasureTheory ProbabilityTheory EdenCommon
open scoped Topology
noncomputable section
namespace EdenShared
local instance : IsProbabilityMeasure P := EdenCommon.one_law.probability
set_option autoImplicit false
set_option maxHeartbeats 2000000

def X (n : ℕ) (w : Field) := T n w / n

theorem rep (n : ℕ) : T n =ᵐ[P] EdenAxis.point n := by
  filter_upwards [EdenAxis.ae_weights] with w hw
  rw [EdenAxis.point, EdenAxis.axis_scale,hw]
  rfl

theorem integrable (n : ℕ) : Integrable (X n) P :=
  ((EdenAxis.point_integrable n).congr (rep n).symm).div_const _

theorem limit : Limit EdenAxis.mu := by
  filter_upwards [EdenAxis.conv,EdenAxis.ae_weights] with w hi hw
  simpa only [EdenAxis.point,EdenAxis.axis_scale,hw,T,reach,passageTime] using hi

theorem mean_times :
    Tendsto (fun n ↦ ∫ w, X n w ∂P) atTop (𝓝 EdenAxis.mu) := by
  have same (n : ℕ) : (∫ w, X n w ∂P) =
      CompanionFPP.meanPassageSequence EdenAxis.axis n / n := by
    unfold X
    rw [integral_div,integral_congr_ae (rep n)]
    exact congrArg (fun x : ℝ ↦ x/n) (EdenAxis.point_mean n)
  have e : EdenAxis.mu = CompanionFPP.directionalMeanConstant EdenAxis.axis :=
    CompanionFPP.timeSeminorm_embed _
  simp_rw [same,e]
  exact CompanionFPP.meanPassageSequence_tendsto _

theorem overlap :
    Tendsto (fun n ↦ ∫ w, min (X n w) EdenAxis.mu ∂P) atTop (𝓝 EdenAxis.mu) := by
  have hu : 0 ≤ EdenAxis.mu := by
    have e : EdenAxis.mu = CompanionFPP.directionalMeanConstant EdenAxis.axis :=
      CompanionFPP.timeSeminorm_embed _
    rw [e]
    exact CompanionFPP.directionalMeanConstant_nonneg _
  have dct : Tendsto (fun n ↦ ∫ w, min (X n w) EdenAxis.mu ∂P)
      atTop (𝓝 (∫ _ : Field, EdenAxis.mu ∂P)) := by
    refine tendsto_integral_of_dominated_convergence (fun _ ↦ EdenAxis.mu)
      (fun n ↦ (show Integrable (fun w ↦ min (X n w) EdenAxis.mu) P from
        (integrable n).inf (integrable_const EdenAxis.mu)).aestronglyMeasurable)
      (integrable_const _) ?_ ?_
    · intro n
      filter_upwards [EdenCommon.one_law.ae_positive] with w hw
      have hn : 0 ≤ X n w :=
        div_nonneg (passageTime_nonneg w (fun e ↦ (hw e).le) 0 _) (Nat.cast_nonneg _)
      rw [Real.norm_eq_abs,abs_of_nonneg (le_min hn hu)]
      exact min_le_right _ _
    · filter_upwards [limit] with w hw
      simpa only [min_self,X] using hw.min (tendsto_const_nhds (x := EdenAxis.mu))
  simpa only [integral_const,probReal_univ,one_smul] using dct

theorem L1 :
    Tendsto (fun n ↦ ∫ w, |T n w / n - EdenAxis.mu| ∂P) atTop (𝓝 0) := by
  have eq (n : ℕ) :
      (∫ w, |T n w / n - EdenAxis.mu| ∂P) =
       (∫ w, X n w ∂P) + EdenAxis.mu - 2 * (∫ w, min (X n w) EdenAxis.mu ∂P) := by
    have hx := integrable n
    have hy := integrable_const (μ := P) EdenAxis.mu
    have e (w : Field) : |T n w / n - EdenAxis.mu| =
        X n w + EdenAxis.mu - 2*min (X n w) EdenAxis.mu := by
      change |X n w - EdenAxis.mu| = _
      rcases le_total (X n w) EdenAxis.mu with le|le
      · rw [abs_of_nonpos (sub_nonpos.mpr le),min_eq_left le]; ring
      · rw [abs_of_nonneg (sub_nonneg.mpr le),min_eq_right le]; ring
    simp_rw [e]
    have add : Integrable (fun w ↦ X n w + EdenAxis.mu) P := hx.add hy
    have join : Integrable (fun w ↦ min (X n w) EdenAxis.mu) P := hx.inf hy
    rw [integral_sub add (join.const_mul 2), integral_add hx hy,
      integral_const,probReal_univ,one_smul, integral_const_mul]
  simp_rw [eq]
  simpa only [show EdenAxis.mu + EdenAxis.mu - 2*EdenAxis.mu = 0 by ring] using
    (mean_times.add (tendsto_const_nhds (x := EdenAxis.mu))).sub (overlap.const_mul 2)

end EdenShared
end
#check EdenShared.L1
#print axioms EdenShared.rep
#print axioms EdenShared.mean_times
#print axioms EdenShared.L1

