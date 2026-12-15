import TiltDB
import TiltImport
import Zone0690
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1381

private noncomputable def pk5524 : Packet EdenMoment.prices 5524 Bundle0690.v4 :=
  witness% EdenMoment.prices 5524 Zone690.valid4 Bundle0690.v4
private theorem check5524 : test 5524 Bundle0690.v4 (EdenMoment.prices 5524) pk5524.result = true := by decide +kernel
theorem ok5524 : Done EdenMoment.prices 5524 := ⟨Bundle0690.v4,pk5524,check5524⟩

private noncomputable def pk5525 : Packet EdenMoment.prices 5525 Bundle0690.v5 :=
  witness% EdenMoment.prices 5525 Zone690.valid5 Bundle0690.v5
private theorem check5525 : test 5525 Bundle0690.v5 (EdenMoment.prices 5525) pk5525.result = true := by decide +kernel
theorem ok5525 : Done EdenMoment.prices 5525 := ⟨Bundle0690.v5,pk5525,check5525⟩

private noncomputable def pk5526 : Packet EdenMoment.prices 5526 Bundle0690.v6 :=
  witness% EdenMoment.prices 5526 Zone690.valid6 Bundle0690.v6
private theorem check5526 : test 5526 Bundle0690.v6 (EdenMoment.prices 5526) pk5526.result = true := by decide +kernel
theorem ok5526 : Done EdenMoment.prices 5526 := ⟨Bundle0690.v6,pk5526,check5526⟩

private noncomputable def pk5527 : Packet EdenMoment.prices 5527 Bundle0690.v7 :=
  witness% EdenMoment.prices 5527 Zone690.valid7 Bundle0690.v7
private theorem check5527 : test 5527 Bundle0690.v7 (EdenMoment.prices 5527) pk5527.result = true := by decide +kernel
theorem ok5527 : Done EdenMoment.prices 5527 := ⟨Bundle0690.v7,pk5527,check5527⟩
theorem ready : Complete prices 5524 5528 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5524) (EdenMoment.single ok5525)) (EdenMoment.merge (EdenMoment.single ok5526) (EdenMoment.single ok5527)))
end TiltSeg1381
#print axioms TiltSeg1381.ready
