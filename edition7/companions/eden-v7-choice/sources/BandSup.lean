import RectError

/-! A countable cover estimate written using only finite subsums. A maximum need not be attained. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenAxis EdenGammaPaths
open scoped Topology
noncomputable section
namespace EdenBands
open Real EdenRect EdenMirror Finset
set_option autoImplicit false
set_option maxHeartbeats 4200000
set_option maxRecDepth 16000
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

open scoped ENNReal
theorem domination {ι : Type} [Countable ι] {g : Sample → ℝ} {f : ι → Sample → ℝ} {B : ℝ}
    (gi : Integrable g law) (pos : ∀ w, 0 ≤ g w)
    (fi : ∀ i, Integrable (f i) law) (fp : ∀ i w, 0 ≤ f i w)
    (cover : ∀ w z, (∀ i, f i w ≤ z) → g w ≤ z)
    (bp : 0 ≤ B) (cap : ∀ S : Finset ι, ∑ i ∈ S, (∫ w, f i w ∂law) ≤ B) :
    (∫ w, g w ∂law) ≤ B := by
  let F (i : ι) (w : Sample) := ENNReal.ofReal (f i w)
  have m (i : ι) : AEMeasurable (F i) law := (fi i).aemeasurable.ennreal_ofReal
  have h (w : Sample) : ENNReal.ofReal (g w) ≤ ∑' i, F i w := by
    by_cases t : (∑' i, F i w) = ⊤
    · rw [t];exact le_top
    apply (ENNReal.ofReal_le_iff_le_toReal t).mpr
    apply cover
    intro i
    apply (ENNReal.ofReal_le_iff_le_toReal t).mp
    change F i w ≤ _
    rw [ENNReal.tsum_eq_iSup_sum]
    exact le_iSup_of_le ({i} : Finset ι) (by simp)
  apply (ENNReal.ofReal_le_ofReal_iff bp).mp
  rw [ofReal_integral_eq_lintegral_ofReal gi (Eventually.of_forall pos)]
  refine (lintegral_mono h).trans ?_
  rw [lintegral_tsum m,ENNReal.tsum_eq_iSup_sum]
  apply iSup_le
  intro s
  have u (i : ι) : (∫⁻ w, F i w ∂law) = ENNReal.ofReal (∫ w, f i w ∂law) :=
    (ofReal_integral_eq_lintegral_ofReal (fi i) (Eventually.of_forall (fp i))).symm
  simp_rw [u]
  rw [← ENNReal.ofReal_sum_of_nonneg (fun i _ ↦ integral_nonneg (fp i))]
  exact ENNReal.ofReal_le_ofReal (cap s)

end EdenBands
#print axioms EdenBands.domination
