import TiltDB
import TiltImport
import Zone0681
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1362

private noncomputable def pk5448 : Packet EdenMoment.prices 5448 Bundle0681.v0 :=
  witness% EdenMoment.prices 5448 Zone681.valid0 Bundle0681.v0
private theorem check5448 : test 5448 Bundle0681.v0 (EdenMoment.prices 5448) pk5448.result = true := by decide +kernel
theorem ok5448 : Done EdenMoment.prices 5448 := ⟨Bundle0681.v0,pk5448,check5448⟩

private noncomputable def pk5449 : Packet EdenMoment.prices 5449 Bundle0681.v1 :=
  witness% EdenMoment.prices 5449 Zone681.valid1 Bundle0681.v1
private theorem check5449 : test 5449 Bundle0681.v1 (EdenMoment.prices 5449) pk5449.result = true := by decide +kernel
theorem ok5449 : Done EdenMoment.prices 5449 := ⟨Bundle0681.v1,pk5449,check5449⟩

private noncomputable def pk5450 : Packet EdenMoment.prices 5450 Bundle0681.v2 :=
  witness% EdenMoment.prices 5450 Zone681.valid2 Bundle0681.v2
private theorem check5450 : test 5450 Bundle0681.v2 (EdenMoment.prices 5450) pk5450.result = true := by decide +kernel
theorem ok5450 : Done EdenMoment.prices 5450 := ⟨Bundle0681.v2,pk5450,check5450⟩

private noncomputable def pk5451 : Packet EdenMoment.prices 5451 Bundle0681.v3 :=
  witness% EdenMoment.prices 5451 Zone681.valid3 Bundle0681.v3
private theorem check5451 : test 5451 Bundle0681.v3 (EdenMoment.prices 5451) pk5451.result = true := by decide +kernel
theorem ok5451 : Done EdenMoment.prices 5451 := ⟨Bundle0681.v3,pk5451,check5451⟩
theorem ready : Complete prices 5448 5452 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5448) (EdenMoment.single ok5449)) (EdenMoment.merge (EdenMoment.single ok5450) (EdenMoment.single ok5451)))
end TiltSeg1362
#print axioms TiltSeg1362.ready
