import TiltDB
import TiltImport
import Zone0310
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0620

private noncomputable def pk2480 : Packet EdenMoment.prices 2480 Bundle0310.v0 :=
  witness% EdenMoment.prices 2480 Zone310.valid0 Bundle0310.v0
private theorem check2480 : test 2480 Bundle0310.v0 (EdenMoment.prices 2480) pk2480.result = true := by decide +kernel
theorem ok2480 : Done EdenMoment.prices 2480 := ⟨Bundle0310.v0,pk2480,check2480⟩

private noncomputable def pk2481 : Packet EdenMoment.prices 2481 Bundle0310.v1 :=
  witness% EdenMoment.prices 2481 Zone310.valid1 Bundle0310.v1
private theorem check2481 : test 2481 Bundle0310.v1 (EdenMoment.prices 2481) pk2481.result = true := by decide +kernel
theorem ok2481 : Done EdenMoment.prices 2481 := ⟨Bundle0310.v1,pk2481,check2481⟩

private noncomputable def pk2482 : Packet EdenMoment.prices 2482 Bundle0310.v2 :=
  witness% EdenMoment.prices 2482 Zone310.valid2 Bundle0310.v2
private theorem check2482 : test 2482 Bundle0310.v2 (EdenMoment.prices 2482) pk2482.result = true := by decide +kernel
theorem ok2482 : Done EdenMoment.prices 2482 := ⟨Bundle0310.v2,pk2482,check2482⟩

private noncomputable def pk2483 : Packet EdenMoment.prices 2483 Bundle0310.v3 :=
  witness% EdenMoment.prices 2483 Zone310.valid3 Bundle0310.v3
private theorem check2483 : test 2483 Bundle0310.v3 (EdenMoment.prices 2483) pk2483.result = true := by decide +kernel
theorem ok2483 : Done EdenMoment.prices 2483 := ⟨Bundle0310.v3,pk2483,check2483⟩
theorem ready : Complete prices 2480 2484 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2480) (EdenMoment.single ok2481)) (EdenMoment.merge (EdenMoment.single ok2482) (EdenMoment.single ok2483)))
end TiltSeg0620
#print axioms TiltSeg0620.ready
