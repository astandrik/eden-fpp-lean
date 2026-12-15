import TiltDB
import TiltImport
import Zone0152
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0304

private noncomputable def pk1216 : Packet EdenMoment.prices 1216 Bundle0152.v0 :=
  witness% EdenMoment.prices 1216 Zone152.valid0 Bundle0152.v0
private theorem check1216 : test 1216 Bundle0152.v0 (EdenMoment.prices 1216) pk1216.result = true := by decide +kernel
theorem ok1216 : Done EdenMoment.prices 1216 := ⟨Bundle0152.v0,pk1216,check1216⟩

private noncomputable def pk1217 : Packet EdenMoment.prices 1217 Bundle0152.v1 :=
  witness% EdenMoment.prices 1217 Zone152.valid1 Bundle0152.v1
private theorem check1217 : test 1217 Bundle0152.v1 (EdenMoment.prices 1217) pk1217.result = true := by decide +kernel
theorem ok1217 : Done EdenMoment.prices 1217 := ⟨Bundle0152.v1,pk1217,check1217⟩

private noncomputable def pk1218 : Packet EdenMoment.prices 1218 Bundle0152.v2 :=
  witness% EdenMoment.prices 1218 Zone152.valid2 Bundle0152.v2
private theorem check1218 : test 1218 Bundle0152.v2 (EdenMoment.prices 1218) pk1218.result = true := by decide +kernel
theorem ok1218 : Done EdenMoment.prices 1218 := ⟨Bundle0152.v2,pk1218,check1218⟩

private noncomputable def pk1219 : Packet EdenMoment.prices 1219 Bundle0152.v3 :=
  witness% EdenMoment.prices 1219 Zone152.valid3 Bundle0152.v3
private theorem check1219 : test 1219 Bundle0152.v3 (EdenMoment.prices 1219) pk1219.result = true := by decide +kernel
theorem ok1219 : Done EdenMoment.prices 1219 := ⟨Bundle0152.v3,pk1219,check1219⟩
theorem ready : Complete prices 1216 1220 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1216) (EdenMoment.single ok1217)) (EdenMoment.merge (EdenMoment.single ok1218) (EdenMoment.single ok1219)))
end TiltSeg0304
#print axioms TiltSeg0304.ready
