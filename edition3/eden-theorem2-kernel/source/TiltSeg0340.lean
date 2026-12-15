import TiltDB
import TiltImport
import Zone0170
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0340

private noncomputable def pk1360 : Packet EdenMoment.prices 1360 Bundle0170.v0 :=
  witness% EdenMoment.prices 1360 Zone170.valid0 Bundle0170.v0
private theorem check1360 : test 1360 Bundle0170.v0 (EdenMoment.prices 1360) pk1360.result = true := by decide +kernel
theorem ok1360 : Done EdenMoment.prices 1360 := ⟨Bundle0170.v0,pk1360,check1360⟩

private noncomputable def pk1361 : Packet EdenMoment.prices 1361 Bundle0170.v1 :=
  witness% EdenMoment.prices 1361 Zone170.valid1 Bundle0170.v1
private theorem check1361 : test 1361 Bundle0170.v1 (EdenMoment.prices 1361) pk1361.result = true := by decide +kernel
theorem ok1361 : Done EdenMoment.prices 1361 := ⟨Bundle0170.v1,pk1361,check1361⟩

private noncomputable def pk1362 : Packet EdenMoment.prices 1362 Bundle0170.v2 :=
  witness% EdenMoment.prices 1362 Zone170.valid2 Bundle0170.v2
private theorem check1362 : test 1362 Bundle0170.v2 (EdenMoment.prices 1362) pk1362.result = true := by decide +kernel
theorem ok1362 : Done EdenMoment.prices 1362 := ⟨Bundle0170.v2,pk1362,check1362⟩

private noncomputable def pk1363 : Packet EdenMoment.prices 1363 Bundle0170.v3 :=
  witness% EdenMoment.prices 1363 Zone170.valid3 Bundle0170.v3
private theorem check1363 : test 1363 Bundle0170.v3 (EdenMoment.prices 1363) pk1363.result = true := by decide +kernel
theorem ok1363 : Done EdenMoment.prices 1363 := ⟨Bundle0170.v3,pk1363,check1363⟩
theorem ready : Complete prices 1360 1364 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1360) (EdenMoment.single ok1361)) (EdenMoment.merge (EdenMoment.single ok1362) (EdenMoment.single ok1363)))
end TiltSeg0340
#print axioms TiltSeg0340.ready
