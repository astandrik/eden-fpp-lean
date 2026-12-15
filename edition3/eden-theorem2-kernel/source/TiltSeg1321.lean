import TiltDB
import TiltImport
import Zone0660
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1321

private noncomputable def pk5284 : Packet EdenMoment.prices 5284 Bundle0660.v4 :=
  witness% EdenMoment.prices 5284 Zone660.valid4 Bundle0660.v4
private theorem check5284 : test 5284 Bundle0660.v4 (EdenMoment.prices 5284) pk5284.result = true := by decide +kernel
theorem ok5284 : Done EdenMoment.prices 5284 := ⟨Bundle0660.v4,pk5284,check5284⟩

private noncomputable def pk5285 : Packet EdenMoment.prices 5285 Bundle0660.v5 :=
  witness% EdenMoment.prices 5285 Zone660.valid5 Bundle0660.v5
private theorem check5285 : test 5285 Bundle0660.v5 (EdenMoment.prices 5285) pk5285.result = true := by decide +kernel
theorem ok5285 : Done EdenMoment.prices 5285 := ⟨Bundle0660.v5,pk5285,check5285⟩

private noncomputable def pk5286 : Packet EdenMoment.prices 5286 Bundle0660.v6 :=
  witness% EdenMoment.prices 5286 Zone660.valid6 Bundle0660.v6
private theorem check5286 : test 5286 Bundle0660.v6 (EdenMoment.prices 5286) pk5286.result = true := by decide +kernel
theorem ok5286 : Done EdenMoment.prices 5286 := ⟨Bundle0660.v6,pk5286,check5286⟩

private noncomputable def pk5287 : Packet EdenMoment.prices 5287 Bundle0660.v7 :=
  witness% EdenMoment.prices 5287 Zone660.valid7 Bundle0660.v7
private theorem check5287 : test 5287 Bundle0660.v7 (EdenMoment.prices 5287) pk5287.result = true := by decide +kernel
theorem ok5287 : Done EdenMoment.prices 5287 := ⟨Bundle0660.v7,pk5287,check5287⟩
theorem ready : Complete prices 5284 5288 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5284) (EdenMoment.single ok5285)) (EdenMoment.merge (EdenMoment.single ok5286) (EdenMoment.single ok5287)))
end TiltSeg1321
#print axioms TiltSeg1321.ready
