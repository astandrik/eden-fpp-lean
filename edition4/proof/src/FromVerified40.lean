import FortyTargets
import Million40
import FlatSharp01

/-! The conjunction of the three independent statements. The only local
hypothesis exposed here is the finite family of 17 certified planes. -/
noncomputable section
namespace EdenForty
open MeasureTheory Filter IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 16000

theorem sharper_of_verified01 (verified : ∀ d : Fin 17, Passed01 d.val) :
    EdenSharper40 := by
  have lo := sharp_lower_of_planes01 verified
  have hi : EdenAxis.mu ≤ (10^27 : ℝ)/2439267478112032667356825409 := by
    exact Eden897.upper.trans_eq (by norm_num)
  have pos : 0 < EdenAxis.mu := lt_trans (by norm_num) lo
  refine ⟨EdenAxis.mu, ⟨lo,hi,hi.trans_lt (by norm_num),?_,?_,IndependentAxis.limits⟩,?_⟩
  · rw [le_div_iff₀ pos]
    linarith only [hi]
  · rw [div_lt_iff₀ pos]
    linarith only [lo]
  · exact fun c hc ↦ IndependentAxis.identify hc.2.2.2.2.2.1

theorem million_of_verified01 (verified : ∀ d : Fin 17, Passed01 d.val) :
    EdenMillion40 := by
  have h := sharp_lower_of_planes01 verified
  exact ⟨Million.mean h, Million.narrow h, Million.wide h⟩

theorem from_verified01 (verified : ∀ d : Fin 17, Passed01 d.val) :
    EdenTwoFifths ∧ EdenSharper40 ∧ EdenMillion40 :=
  ⟨unique_of_planes01 verified, sharper_of_verified01 verified, million_of_verified01 verified⟩

end EdenForty
#check EdenForty.from_verified01
#print axioms EdenForty.sharper_of_verified01
#print axioms EdenForty.million_of_verified01
#print axioms EdenForty.from_verified01
