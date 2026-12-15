import EdenCommon
import PaperLower
import UpperChart
import GammaStatic

/-! Negative control on the physical interpretation of the tilted price test. -/
open OAI.PlanarFPP EdenAxis EdenUpper MeasureTheory Real
noncomputable section
namespace RepeatedTilt
set_option autoImplicit false
set_option maxHeartbeats 3000000
local instance : IsProbabilityMeasure EdenAxis.law :=
  exponentialProductLaw_environment.probability

def eta : ℝ := 14/1000
def ratio : ℝ := 31441037/31250000
def front : Label := (0,0)
def east : Slot := ⟨front,.east⟩

theorem wrong_duplication :
    (1-eta < 1/ratio) ∧
    ((∑ _ : Fin 3, 1/ratio) ≤ 3-eta) ∧
    Supplied {front} {front} 1 east ∧
    ¬Function.Injective (fun _ : Fin 3 ↦ east) := by
  refine ⟨?_,?_,?_,?_⟩
  · norm_num [ratio,eta]
  · norm_num [ratio,eta]
  · refine ⟨⟨0,false⟩,?_⟩
    intro b hb
    have eq : b = front := Finset.mem_singleton.mp hb
    subst b
    left
    simp [rebase,addr,Frame.act,Slot.target,east,front,Step.delta]
  · intro hinj
    have h : (0 : Fin 3) = 1 := hinj rfl
    exact (by decide : (0 : Fin 3) ≠ 1) h

theorem impossible_estimate :
    3 < (3-eta)*(∫ w, exp (eta*point 1 w) ∂EdenAxis.law) := by
  have he := (EdenGammaPaths.point_moments 1).exp_integrable
    (show eta < 1 by norm_num [eta])
  have hf := (point_integrable 1).const_mul eta
  have h := integral_mono (hf.add (integrable_const 1)) he
    (fun w ↦ add_one_le_exp (eta*point 1 w))
  simp only [Pi.add_apply] at h
  rw [integral_add hf (integrable_const _),integral_const_mul,integral_const,
      probReal_univ,one_smul] at h
  have mu : (3843339737:ℝ)/10000000000 ≤ EdenAxis.mu := EdenPaper.lower
  have l := mu_le_mean 1
  norm_num only [Nat.cast_one,one_mul,mul_one] at l
  unfold eta at h ⊢
  linarith only [mu,l,h]

end RepeatedTilt
end
#print axioms RepeatedTilt.wrong_duplication
#print axioms RepeatedTilt.impossible_estimate

