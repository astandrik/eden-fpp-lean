import TiltDB
import TiltImport
import Zone0172
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0344

private noncomputable def pk1376 : Packet EdenMoment.prices 1376 Bundle0172.v0 :=
  witness% EdenMoment.prices 1376 Zone172.valid0 Bundle0172.v0
private theorem check1376 : test 1376 Bundle0172.v0 (EdenMoment.prices 1376) pk1376.result = true := by decide +kernel
theorem ok1376 : Done EdenMoment.prices 1376 := ⟨Bundle0172.v0,pk1376,check1376⟩

private noncomputable def pk1377 : Packet EdenMoment.prices 1377 Bundle0172.v1 :=
  witness% EdenMoment.prices 1377 Zone172.valid1 Bundle0172.v1
private theorem check1377 : test 1377 Bundle0172.v1 (EdenMoment.prices 1377) pk1377.result = true := by decide +kernel
theorem ok1377 : Done EdenMoment.prices 1377 := ⟨Bundle0172.v1,pk1377,check1377⟩

private noncomputable def pk1378 : Packet EdenMoment.prices 1378 Bundle0172.v2 :=
  witness% EdenMoment.prices 1378 Zone172.valid2 Bundle0172.v2
private theorem check1378 : test 1378 Bundle0172.v2 (EdenMoment.prices 1378) pk1378.result = true := by decide +kernel
theorem ok1378 : Done EdenMoment.prices 1378 := ⟨Bundle0172.v2,pk1378,check1378⟩

private noncomputable def pk1379 : Packet EdenMoment.prices 1379 Bundle0172.v3 :=
  witness% EdenMoment.prices 1379 Zone172.valid3 Bundle0172.v3
private theorem check1379 : test 1379 Bundle0172.v3 (EdenMoment.prices 1379) pk1379.result = true := by decide +kernel
theorem ok1379 : Done EdenMoment.prices 1379 := ⟨Bundle0172.v3,pk1379,check1379⟩
theorem ready : Complete prices 1376 1380 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1376) (EdenMoment.single ok1377)) (EdenMoment.merge (EdenMoment.single ok1378) (EdenMoment.single ok1379)))
end TiltSeg0344
#print axioms TiltSeg0344.ready
