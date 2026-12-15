import TiltDB
import TiltImport
import Zone0073
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0147

private noncomputable def pk588 : Packet EdenMoment.prices 588 Bundle0073.v4 :=
  witness% EdenMoment.prices 588 Zone73.valid4 Bundle0073.v4
private theorem check588 : test 588 Bundle0073.v4 (EdenMoment.prices 588) pk588.result = true := by decide +kernel
theorem ok588 : Done EdenMoment.prices 588 := ⟨Bundle0073.v4,pk588,check588⟩

private noncomputable def pk589 : Packet EdenMoment.prices 589 Bundle0073.v5 :=
  witness% EdenMoment.prices 589 Zone73.valid5 Bundle0073.v5
private theorem check589 : test 589 Bundle0073.v5 (EdenMoment.prices 589) pk589.result = true := by decide +kernel
theorem ok589 : Done EdenMoment.prices 589 := ⟨Bundle0073.v5,pk589,check589⟩

private noncomputable def pk590 : Packet EdenMoment.prices 590 Bundle0073.v6 :=
  witness% EdenMoment.prices 590 Zone73.valid6 Bundle0073.v6
private theorem check590 : test 590 Bundle0073.v6 (EdenMoment.prices 590) pk590.result = true := by decide +kernel
theorem ok590 : Done EdenMoment.prices 590 := ⟨Bundle0073.v6,pk590,check590⟩

private noncomputable def pk591 : Packet EdenMoment.prices 591 Bundle0073.v7 :=
  witness% EdenMoment.prices 591 Zone73.valid7 Bundle0073.v7
private theorem check591 : test 591 Bundle0073.v7 (EdenMoment.prices 591) pk591.result = true := by decide +kernel
theorem ok591 : Done EdenMoment.prices 591 := ⟨Bundle0073.v7,pk591,check591⟩
theorem ready : Complete prices 588 592 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok588) (EdenMoment.single ok589)) (EdenMoment.merge (EdenMoment.single ok590) (EdenMoment.single ok591)))
end TiltSeg0147
#print axioms TiltSeg0147.ready
