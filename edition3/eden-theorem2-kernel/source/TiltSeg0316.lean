import TiltDB
import TiltImport
import Zone0158
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0316

private noncomputable def pk1264 : Packet EdenMoment.prices 1264 Bundle0158.v0 :=
  witness% EdenMoment.prices 1264 Zone158.valid0 Bundle0158.v0
private theorem check1264 : test 1264 Bundle0158.v0 (EdenMoment.prices 1264) pk1264.result = true := by decide +kernel
theorem ok1264 : Done EdenMoment.prices 1264 := ⟨Bundle0158.v0,pk1264,check1264⟩

private noncomputable def pk1265 : Packet EdenMoment.prices 1265 Bundle0158.v1 :=
  witness% EdenMoment.prices 1265 Zone158.valid1 Bundle0158.v1
private theorem check1265 : test 1265 Bundle0158.v1 (EdenMoment.prices 1265) pk1265.result = true := by decide +kernel
theorem ok1265 : Done EdenMoment.prices 1265 := ⟨Bundle0158.v1,pk1265,check1265⟩

private noncomputable def pk1266 : Packet EdenMoment.prices 1266 Bundle0158.v2 :=
  witness% EdenMoment.prices 1266 Zone158.valid2 Bundle0158.v2
private theorem check1266 : test 1266 Bundle0158.v2 (EdenMoment.prices 1266) pk1266.result = true := by decide +kernel
theorem ok1266 : Done EdenMoment.prices 1266 := ⟨Bundle0158.v2,pk1266,check1266⟩

private noncomputable def pk1267 : Packet EdenMoment.prices 1267 Bundle0158.v3 :=
  witness% EdenMoment.prices 1267 Zone158.valid3 Bundle0158.v3
private theorem check1267 : test 1267 Bundle0158.v3 (EdenMoment.prices 1267) pk1267.result = true := by decide +kernel
theorem ok1267 : Done EdenMoment.prices 1267 := ⟨Bundle0158.v3,pk1267,check1267⟩
theorem ready : Complete prices 1264 1268 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1264) (EdenMoment.single ok1265)) (EdenMoment.merge (EdenMoment.single ok1266) (EdenMoment.single ok1267)))
end TiltSeg0316
#print axioms TiltSeg0316.ready
