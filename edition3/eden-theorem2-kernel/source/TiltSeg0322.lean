import TiltDB
import TiltImport
import Zone0161
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0322

private noncomputable def pk1288 : Packet EdenMoment.prices 1288 Bundle0161.v0 :=
  witness% EdenMoment.prices 1288 Zone161.valid0 Bundle0161.v0
private theorem check1288 : test 1288 Bundle0161.v0 (EdenMoment.prices 1288) pk1288.result = true := by decide +kernel
theorem ok1288 : Done EdenMoment.prices 1288 := ⟨Bundle0161.v0,pk1288,check1288⟩

private noncomputable def pk1289 : Packet EdenMoment.prices 1289 Bundle0161.v1 :=
  witness% EdenMoment.prices 1289 Zone161.valid1 Bundle0161.v1
private theorem check1289 : test 1289 Bundle0161.v1 (EdenMoment.prices 1289) pk1289.result = true := by decide +kernel
theorem ok1289 : Done EdenMoment.prices 1289 := ⟨Bundle0161.v1,pk1289,check1289⟩

private noncomputable def pk1290 : Packet EdenMoment.prices 1290 Bundle0161.v2 :=
  witness% EdenMoment.prices 1290 Zone161.valid2 Bundle0161.v2
private theorem check1290 : test 1290 Bundle0161.v2 (EdenMoment.prices 1290) pk1290.result = true := by decide +kernel
theorem ok1290 : Done EdenMoment.prices 1290 := ⟨Bundle0161.v2,pk1290,check1290⟩

private noncomputable def pk1291 : Packet EdenMoment.prices 1291 Bundle0161.v3 :=
  witness% EdenMoment.prices 1291 Zone161.valid3 Bundle0161.v3
private theorem check1291 : test 1291 Bundle0161.v3 (EdenMoment.prices 1291) pk1291.result = true := by decide +kernel
theorem ok1291 : Done EdenMoment.prices 1291 := ⟨Bundle0161.v3,pk1291,check1291⟩
theorem ready : Complete prices 1288 1292 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1288) (EdenMoment.single ok1289)) (EdenMoment.merge (EdenMoment.single ok1290) (EdenMoment.single ok1291)))
end TiltSeg0322
#print axioms TiltSeg0322.ready
