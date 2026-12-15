import TiltDB
import TiltImport
import Zone0658
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1316

private noncomputable def pk5264 : Packet EdenMoment.prices 5264 Bundle0658.v0 :=
  witness% EdenMoment.prices 5264 Zone658.valid0 Bundle0658.v0
private theorem check5264 : test 5264 Bundle0658.v0 (EdenMoment.prices 5264) pk5264.result = true := by decide +kernel
theorem ok5264 : Done EdenMoment.prices 5264 := ⟨Bundle0658.v0,pk5264,check5264⟩

private noncomputable def pk5265 : Packet EdenMoment.prices 5265 Bundle0658.v1 :=
  witness% EdenMoment.prices 5265 Zone658.valid1 Bundle0658.v1
private theorem check5265 : test 5265 Bundle0658.v1 (EdenMoment.prices 5265) pk5265.result = true := by decide +kernel
theorem ok5265 : Done EdenMoment.prices 5265 := ⟨Bundle0658.v1,pk5265,check5265⟩

private noncomputable def pk5266 : Packet EdenMoment.prices 5266 Bundle0658.v2 :=
  witness% EdenMoment.prices 5266 Zone658.valid2 Bundle0658.v2
private theorem check5266 : test 5266 Bundle0658.v2 (EdenMoment.prices 5266) pk5266.result = true := by decide +kernel
theorem ok5266 : Done EdenMoment.prices 5266 := ⟨Bundle0658.v2,pk5266,check5266⟩

private noncomputable def pk5267 : Packet EdenMoment.prices 5267 Bundle0658.v3 :=
  witness% EdenMoment.prices 5267 Zone658.valid3 Bundle0658.v3
private theorem check5267 : test 5267 Bundle0658.v3 (EdenMoment.prices 5267) pk5267.result = true := by decide +kernel
theorem ok5267 : Done EdenMoment.prices 5267 := ⟨Bundle0658.v3,pk5267,check5267⟩
theorem ready : Complete prices 5264 5268 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5264) (EdenMoment.single ok5265)) (EdenMoment.merge (EdenMoment.single ok5266) (EdenMoment.single ok5267)))
end TiltSeg1316
#print axioms TiltSeg1316.ready
