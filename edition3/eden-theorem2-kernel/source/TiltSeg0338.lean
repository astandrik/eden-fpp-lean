import TiltDB
import TiltImport
import Zone0169
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0338

private noncomputable def pk1352 : Packet EdenMoment.prices 1352 Bundle0169.v0 :=
  witness% EdenMoment.prices 1352 Zone169.valid0 Bundle0169.v0
private theorem check1352 : test 1352 Bundle0169.v0 (EdenMoment.prices 1352) pk1352.result = true := by decide +kernel
theorem ok1352 : Done EdenMoment.prices 1352 := ⟨Bundle0169.v0,pk1352,check1352⟩

private noncomputable def pk1353 : Packet EdenMoment.prices 1353 Bundle0169.v1 :=
  witness% EdenMoment.prices 1353 Zone169.valid1 Bundle0169.v1
private theorem check1353 : test 1353 Bundle0169.v1 (EdenMoment.prices 1353) pk1353.result = true := by decide +kernel
theorem ok1353 : Done EdenMoment.prices 1353 := ⟨Bundle0169.v1,pk1353,check1353⟩

private noncomputable def pk1354 : Packet EdenMoment.prices 1354 Bundle0169.v2 :=
  witness% EdenMoment.prices 1354 Zone169.valid2 Bundle0169.v2
private theorem check1354 : test 1354 Bundle0169.v2 (EdenMoment.prices 1354) pk1354.result = true := by decide +kernel
theorem ok1354 : Done EdenMoment.prices 1354 := ⟨Bundle0169.v2,pk1354,check1354⟩

private noncomputable def pk1355 : Packet EdenMoment.prices 1355 Bundle0169.v3 :=
  witness% EdenMoment.prices 1355 Zone169.valid3 Bundle0169.v3
private theorem check1355 : test 1355 Bundle0169.v3 (EdenMoment.prices 1355) pk1355.result = true := by decide +kernel
theorem ok1355 : Done EdenMoment.prices 1355 := ⟨Bundle0169.v3,pk1355,check1355⟩
theorem ready : Complete prices 1352 1356 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1352) (EdenMoment.single ok1353)) (EdenMoment.merge (EdenMoment.single ok1354) (EdenMoment.single ok1355)))
end TiltSeg0338
#print axioms TiltSeg0338.ready
