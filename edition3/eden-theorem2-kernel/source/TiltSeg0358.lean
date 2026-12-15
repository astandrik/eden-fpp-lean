import TiltDB
import TiltImport
import Zone0179
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0358

private noncomputable def pk1432 : Packet EdenMoment.prices 1432 Bundle0179.v0 :=
  witness% EdenMoment.prices 1432 Zone179.valid0 Bundle0179.v0
private theorem check1432 : test 1432 Bundle0179.v0 (EdenMoment.prices 1432) pk1432.result = true := by decide +kernel
theorem ok1432 : Done EdenMoment.prices 1432 := ⟨Bundle0179.v0,pk1432,check1432⟩

private noncomputable def pk1433 : Packet EdenMoment.prices 1433 Bundle0179.v1 :=
  witness% EdenMoment.prices 1433 Zone179.valid1 Bundle0179.v1
private theorem check1433 : test 1433 Bundle0179.v1 (EdenMoment.prices 1433) pk1433.result = true := by decide +kernel
theorem ok1433 : Done EdenMoment.prices 1433 := ⟨Bundle0179.v1,pk1433,check1433⟩

private noncomputable def pk1434 : Packet EdenMoment.prices 1434 Bundle0179.v2 :=
  witness% EdenMoment.prices 1434 Zone179.valid2 Bundle0179.v2
private theorem check1434 : test 1434 Bundle0179.v2 (EdenMoment.prices 1434) pk1434.result = true := by decide +kernel
theorem ok1434 : Done EdenMoment.prices 1434 := ⟨Bundle0179.v2,pk1434,check1434⟩

private noncomputable def pk1435 : Packet EdenMoment.prices 1435 Bundle0179.v3 :=
  witness% EdenMoment.prices 1435 Zone179.valid3 Bundle0179.v3
private theorem check1435 : test 1435 Bundle0179.v3 (EdenMoment.prices 1435) pk1435.result = true := by decide +kernel
theorem ok1435 : Done EdenMoment.prices 1435 := ⟨Bundle0179.v3,pk1435,check1435⟩
theorem ready : Complete prices 1432 1436 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1432) (EdenMoment.single ok1433)) (EdenMoment.merge (EdenMoment.single ok1434) (EdenMoment.single ok1435)))
end TiltSeg0358
#print axioms TiltSeg0358.ready
