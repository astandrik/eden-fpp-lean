import TiltDB
import TiltImport
import Zone0150
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0301

private noncomputable def pk1204 : Packet EdenMoment.prices 1204 Bundle0150.v4 :=
  witness% EdenMoment.prices 1204 Zone150.valid4 Bundle0150.v4
private theorem check1204 : test 1204 Bundle0150.v4 (EdenMoment.prices 1204) pk1204.result = true := by decide +kernel
theorem ok1204 : Done EdenMoment.prices 1204 := ⟨Bundle0150.v4,pk1204,check1204⟩

private noncomputable def pk1205 : Packet EdenMoment.prices 1205 Bundle0150.v5 :=
  witness% EdenMoment.prices 1205 Zone150.valid5 Bundle0150.v5
private theorem check1205 : test 1205 Bundle0150.v5 (EdenMoment.prices 1205) pk1205.result = true := by decide +kernel
theorem ok1205 : Done EdenMoment.prices 1205 := ⟨Bundle0150.v5,pk1205,check1205⟩

private noncomputable def pk1206 : Packet EdenMoment.prices 1206 Bundle0150.v6 :=
  witness% EdenMoment.prices 1206 Zone150.valid6 Bundle0150.v6
private theorem check1206 : test 1206 Bundle0150.v6 (EdenMoment.prices 1206) pk1206.result = true := by decide +kernel
theorem ok1206 : Done EdenMoment.prices 1206 := ⟨Bundle0150.v6,pk1206,check1206⟩

private noncomputable def pk1207 : Packet EdenMoment.prices 1207 Bundle0150.v7 :=
  witness% EdenMoment.prices 1207 Zone150.valid7 Bundle0150.v7
private theorem check1207 : test 1207 Bundle0150.v7 (EdenMoment.prices 1207) pk1207.result = true := by decide +kernel
theorem ok1207 : Done EdenMoment.prices 1207 := ⟨Bundle0150.v7,pk1207,check1207⟩
theorem ready : Complete prices 1204 1208 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1204) (EdenMoment.single ok1205)) (EdenMoment.merge (EdenMoment.single ok1206) (EdenMoment.single ok1207)))
end TiltSeg0301
#print axioms TiltSeg0301.ready
