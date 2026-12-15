import TiltDB
import TiltImport
import Zone0660
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1320

private noncomputable def pk5280 : Packet EdenMoment.prices 5280 Bundle0660.v0 :=
  witness% EdenMoment.prices 5280 Zone660.valid0 Bundle0660.v0
private theorem check5280 : test 5280 Bundle0660.v0 (EdenMoment.prices 5280) pk5280.result = true := by decide +kernel
theorem ok5280 : Done EdenMoment.prices 5280 := ⟨Bundle0660.v0,pk5280,check5280⟩

private noncomputable def pk5281 : Packet EdenMoment.prices 5281 Bundle0660.v1 :=
  witness% EdenMoment.prices 5281 Zone660.valid1 Bundle0660.v1
private theorem check5281 : test 5281 Bundle0660.v1 (EdenMoment.prices 5281) pk5281.result = true := by decide +kernel
theorem ok5281 : Done EdenMoment.prices 5281 := ⟨Bundle0660.v1,pk5281,check5281⟩

private noncomputable def pk5282 : Packet EdenMoment.prices 5282 Bundle0660.v2 :=
  witness% EdenMoment.prices 5282 Zone660.valid2 Bundle0660.v2
private theorem check5282 : test 5282 Bundle0660.v2 (EdenMoment.prices 5282) pk5282.result = true := by decide +kernel
theorem ok5282 : Done EdenMoment.prices 5282 := ⟨Bundle0660.v2,pk5282,check5282⟩

private noncomputable def pk5283 : Packet EdenMoment.prices 5283 Bundle0660.v3 :=
  witness% EdenMoment.prices 5283 Zone660.valid3 Bundle0660.v3
private theorem check5283 : test 5283 Bundle0660.v3 (EdenMoment.prices 5283) pk5283.result = true := by decide +kernel
theorem ok5283 : Done EdenMoment.prices 5283 := ⟨Bundle0660.v3,pk5283,check5283⟩
theorem ready : Complete prices 5280 5284 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5280) (EdenMoment.single ok5281)) (EdenMoment.merge (EdenMoment.single ok5282) (EdenMoment.single ok5283)))
end TiltSeg1320
#print axioms TiltSeg1320.ready
