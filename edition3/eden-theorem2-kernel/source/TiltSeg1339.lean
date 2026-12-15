import TiltDB
import TiltImport
import Zone0669
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1339

private noncomputable def pk5356 : Packet EdenMoment.prices 5356 Bundle0669.v4 :=
  witness% EdenMoment.prices 5356 Zone669.valid4 Bundle0669.v4
private theorem check5356 : test 5356 Bundle0669.v4 (EdenMoment.prices 5356) pk5356.result = true := by decide +kernel
theorem ok5356 : Done EdenMoment.prices 5356 := ⟨Bundle0669.v4,pk5356,check5356⟩

private noncomputable def pk5357 : Packet EdenMoment.prices 5357 Bundle0669.v5 :=
  witness% EdenMoment.prices 5357 Zone669.valid5 Bundle0669.v5
private theorem check5357 : test 5357 Bundle0669.v5 (EdenMoment.prices 5357) pk5357.result = true := by decide +kernel
theorem ok5357 : Done EdenMoment.prices 5357 := ⟨Bundle0669.v5,pk5357,check5357⟩

private noncomputable def pk5358 : Packet EdenMoment.prices 5358 Bundle0669.v6 :=
  witness% EdenMoment.prices 5358 Zone669.valid6 Bundle0669.v6
private theorem check5358 : test 5358 Bundle0669.v6 (EdenMoment.prices 5358) pk5358.result = true := by decide +kernel
theorem ok5358 : Done EdenMoment.prices 5358 := ⟨Bundle0669.v6,pk5358,check5358⟩

private noncomputable def pk5359 : Packet EdenMoment.prices 5359 Bundle0669.v7 :=
  witness% EdenMoment.prices 5359 Zone669.valid7 Bundle0669.v7
private theorem check5359 : test 5359 Bundle0669.v7 (EdenMoment.prices 5359) pk5359.result = true := by decide +kernel
theorem ok5359 : Done EdenMoment.prices 5359 := ⟨Bundle0669.v7,pk5359,check5359⟩
theorem ready : Complete prices 5356 5360 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5356) (EdenMoment.single ok5357)) (EdenMoment.merge (EdenMoment.single ok5358) (EdenMoment.single ok5359)))
end TiltSeg1339
#print axioms TiltSeg1339.ready
