import TiltDB
import TiltImport
import Zone0153
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0306

private noncomputable def pk1224 : Packet EdenMoment.prices 1224 Bundle0153.v0 :=
  witness% EdenMoment.prices 1224 Zone153.valid0 Bundle0153.v0
private theorem check1224 : test 1224 Bundle0153.v0 (EdenMoment.prices 1224) pk1224.result = true := by decide +kernel
theorem ok1224 : Done EdenMoment.prices 1224 := ⟨Bundle0153.v0,pk1224,check1224⟩

private noncomputable def pk1225 : Packet EdenMoment.prices 1225 Bundle0153.v1 :=
  witness% EdenMoment.prices 1225 Zone153.valid1 Bundle0153.v1
private theorem check1225 : test 1225 Bundle0153.v1 (EdenMoment.prices 1225) pk1225.result = true := by decide +kernel
theorem ok1225 : Done EdenMoment.prices 1225 := ⟨Bundle0153.v1,pk1225,check1225⟩

private noncomputable def pk1226 : Packet EdenMoment.prices 1226 Bundle0153.v2 :=
  witness% EdenMoment.prices 1226 Zone153.valid2 Bundle0153.v2
private theorem check1226 : test 1226 Bundle0153.v2 (EdenMoment.prices 1226) pk1226.result = true := by decide +kernel
theorem ok1226 : Done EdenMoment.prices 1226 := ⟨Bundle0153.v2,pk1226,check1226⟩

private noncomputable def pk1227 : Packet EdenMoment.prices 1227 Bundle0153.v3 :=
  witness% EdenMoment.prices 1227 Zone153.valid3 Bundle0153.v3
private theorem check1227 : test 1227 Bundle0153.v3 (EdenMoment.prices 1227) pk1227.result = true := by decide +kernel
theorem ok1227 : Done EdenMoment.prices 1227 := ⟨Bundle0153.v3,pk1227,check1227⟩
theorem ready : Complete prices 1224 1228 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1224) (EdenMoment.single ok1225)) (EdenMoment.merge (EdenMoment.single ok1226) (EdenMoment.single ok1227)))
end TiltSeg0306
#print axioms TiltSeg0306.ready
