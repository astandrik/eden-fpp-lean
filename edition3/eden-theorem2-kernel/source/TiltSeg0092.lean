import TiltDB
import TiltImport
import Zone0046
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0092

private noncomputable def pk368 : Packet EdenMoment.prices 368 Bundle0046.v0 :=
  witness% EdenMoment.prices 368 Zone46.valid0 Bundle0046.v0
private theorem check368 : test 368 Bundle0046.v0 (EdenMoment.prices 368) pk368.result = true := by decide +kernel
theorem ok368 : Done EdenMoment.prices 368 := ⟨Bundle0046.v0,pk368,check368⟩

private noncomputable def pk369 : Packet EdenMoment.prices 369 Bundle0046.v1 :=
  witness% EdenMoment.prices 369 Zone46.valid1 Bundle0046.v1
private theorem check369 : test 369 Bundle0046.v1 (EdenMoment.prices 369) pk369.result = true := by decide +kernel
theorem ok369 : Done EdenMoment.prices 369 := ⟨Bundle0046.v1,pk369,check369⟩

private noncomputable def pk370 : Packet EdenMoment.prices 370 Bundle0046.v2 :=
  witness% EdenMoment.prices 370 Zone46.valid2 Bundle0046.v2
private theorem check370 : test 370 Bundle0046.v2 (EdenMoment.prices 370) pk370.result = true := by decide +kernel
theorem ok370 : Done EdenMoment.prices 370 := ⟨Bundle0046.v2,pk370,check370⟩

private noncomputable def pk371 : Packet EdenMoment.prices 371 Bundle0046.v3 :=
  witness% EdenMoment.prices 371 Zone46.valid3 Bundle0046.v3
private theorem check371 : test 371 Bundle0046.v3 (EdenMoment.prices 371) pk371.result = true := by decide +kernel
theorem ok371 : Done EdenMoment.prices 371 := ⟨Bundle0046.v3,pk371,check371⟩
theorem ready : Complete prices 368 372 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok368) (EdenMoment.single ok369)) (EdenMoment.merge (EdenMoment.single ok370) (EdenMoment.single ok371)))
end TiltSeg0092
#print axioms TiltSeg0092.ready
