import TiltDB
import TiltImport
import Zone0168
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0336

private noncomputable def pk1344 : Packet EdenMoment.prices 1344 Bundle0168.v0 :=
  witness% EdenMoment.prices 1344 Zone168.valid0 Bundle0168.v0
private theorem check1344 : test 1344 Bundle0168.v0 (EdenMoment.prices 1344) pk1344.result = true := by decide +kernel
theorem ok1344 : Done EdenMoment.prices 1344 := ⟨Bundle0168.v0,pk1344,check1344⟩

private noncomputable def pk1345 : Packet EdenMoment.prices 1345 Bundle0168.v1 :=
  witness% EdenMoment.prices 1345 Zone168.valid1 Bundle0168.v1
private theorem check1345 : test 1345 Bundle0168.v1 (EdenMoment.prices 1345) pk1345.result = true := by decide +kernel
theorem ok1345 : Done EdenMoment.prices 1345 := ⟨Bundle0168.v1,pk1345,check1345⟩

private noncomputable def pk1346 : Packet EdenMoment.prices 1346 Bundle0168.v2 :=
  witness% EdenMoment.prices 1346 Zone168.valid2 Bundle0168.v2
private theorem check1346 : test 1346 Bundle0168.v2 (EdenMoment.prices 1346) pk1346.result = true := by decide +kernel
theorem ok1346 : Done EdenMoment.prices 1346 := ⟨Bundle0168.v2,pk1346,check1346⟩

private noncomputable def pk1347 : Packet EdenMoment.prices 1347 Bundle0168.v3 :=
  witness% EdenMoment.prices 1347 Zone168.valid3 Bundle0168.v3
private theorem check1347 : test 1347 Bundle0168.v3 (EdenMoment.prices 1347) pk1347.result = true := by decide +kernel
theorem ok1347 : Done EdenMoment.prices 1347 := ⟨Bundle0168.v3,pk1347,check1347⟩
theorem ready : Complete prices 1344 1348 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1344) (EdenMoment.single ok1345)) (EdenMoment.merge (EdenMoment.single ok1346) (EdenMoment.single ok1347)))
end TiltSeg0336
#print axioms TiltSeg0336.ready
