import TiltDB
import TiltImport
import Zone0167
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0334

private noncomputable def pk1336 : Packet EdenMoment.prices 1336 Bundle0167.v0 :=
  witness% EdenMoment.prices 1336 Zone167.valid0 Bundle0167.v0
private theorem check1336 : test 1336 Bundle0167.v0 (EdenMoment.prices 1336) pk1336.result = true := by decide +kernel
theorem ok1336 : Done EdenMoment.prices 1336 := ⟨Bundle0167.v0,pk1336,check1336⟩

private noncomputable def pk1337 : Packet EdenMoment.prices 1337 Bundle0167.v1 :=
  witness% EdenMoment.prices 1337 Zone167.valid1 Bundle0167.v1
private theorem check1337 : test 1337 Bundle0167.v1 (EdenMoment.prices 1337) pk1337.result = true := by decide +kernel
theorem ok1337 : Done EdenMoment.prices 1337 := ⟨Bundle0167.v1,pk1337,check1337⟩

private noncomputable def pk1338 : Packet EdenMoment.prices 1338 Bundle0167.v2 :=
  witness% EdenMoment.prices 1338 Zone167.valid2 Bundle0167.v2
private theorem check1338 : test 1338 Bundle0167.v2 (EdenMoment.prices 1338) pk1338.result = true := by decide +kernel
theorem ok1338 : Done EdenMoment.prices 1338 := ⟨Bundle0167.v2,pk1338,check1338⟩

private noncomputable def pk1339 : Packet EdenMoment.prices 1339 Bundle0167.v3 :=
  witness% EdenMoment.prices 1339 Zone167.valid3 Bundle0167.v3
private theorem check1339 : test 1339 Bundle0167.v3 (EdenMoment.prices 1339) pk1339.result = true := by decide +kernel
theorem ok1339 : Done EdenMoment.prices 1339 := ⟨Bundle0167.v3,pk1339,check1339⟩
theorem ready : Complete prices 1336 1340 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1336) (EdenMoment.single ok1337)) (EdenMoment.merge (EdenMoment.single ok1338) (EdenMoment.single ok1339)))
end TiltSeg0334
#print axioms TiltSeg0334.ready
