import TiltDB
import TiltImport
import Zone0164
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0328

private noncomputable def pk1312 : Packet EdenMoment.prices 1312 Bundle0164.v0 :=
  witness% EdenMoment.prices 1312 Zone164.valid0 Bundle0164.v0
private theorem check1312 : test 1312 Bundle0164.v0 (EdenMoment.prices 1312) pk1312.result = true := by decide +kernel
theorem ok1312 : Done EdenMoment.prices 1312 := ⟨Bundle0164.v0,pk1312,check1312⟩

private noncomputable def pk1313 : Packet EdenMoment.prices 1313 Bundle0164.v1 :=
  witness% EdenMoment.prices 1313 Zone164.valid1 Bundle0164.v1
private theorem check1313 : test 1313 Bundle0164.v1 (EdenMoment.prices 1313) pk1313.result = true := by decide +kernel
theorem ok1313 : Done EdenMoment.prices 1313 := ⟨Bundle0164.v1,pk1313,check1313⟩

private noncomputable def pk1314 : Packet EdenMoment.prices 1314 Bundle0164.v2 :=
  witness% EdenMoment.prices 1314 Zone164.valid2 Bundle0164.v2
private theorem check1314 : test 1314 Bundle0164.v2 (EdenMoment.prices 1314) pk1314.result = true := by decide +kernel
theorem ok1314 : Done EdenMoment.prices 1314 := ⟨Bundle0164.v2,pk1314,check1314⟩

private noncomputable def pk1315 : Packet EdenMoment.prices 1315 Bundle0164.v3 :=
  witness% EdenMoment.prices 1315 Zone164.valid3 Bundle0164.v3
private theorem check1315 : test 1315 Bundle0164.v3 (EdenMoment.prices 1315) pk1315.result = true := by decide +kernel
theorem ok1315 : Done EdenMoment.prices 1315 := ⟨Bundle0164.v3,pk1315,check1315⟩
theorem ready : Complete prices 1312 1316 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1312) (EdenMoment.single ok1313)) (EdenMoment.merge (EdenMoment.single ok1314) (EdenMoment.single ok1315)))
end TiltSeg0328
#print axioms TiltSeg0328.ready
