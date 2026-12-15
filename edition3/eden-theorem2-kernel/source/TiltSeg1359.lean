import TiltDB
import TiltImport
import Zone0679
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1359

private noncomputable def pk5436 : Packet EdenMoment.prices 5436 Bundle0679.v4 :=
  witness% EdenMoment.prices 5436 Zone679.valid4 Bundle0679.v4
private theorem check5436 : test 5436 Bundle0679.v4 (EdenMoment.prices 5436) pk5436.result = true := by decide +kernel
theorem ok5436 : Done EdenMoment.prices 5436 := ⟨Bundle0679.v4,pk5436,check5436⟩

private noncomputable def pk5437 : Packet EdenMoment.prices 5437 Bundle0679.v5 :=
  witness% EdenMoment.prices 5437 Zone679.valid5 Bundle0679.v5
private theorem check5437 : test 5437 Bundle0679.v5 (EdenMoment.prices 5437) pk5437.result = true := by decide +kernel
theorem ok5437 : Done EdenMoment.prices 5437 := ⟨Bundle0679.v5,pk5437,check5437⟩

private noncomputable def pk5438 : Packet EdenMoment.prices 5438 Bundle0679.v6 :=
  witness% EdenMoment.prices 5438 Zone679.valid6 Bundle0679.v6
private theorem check5438 : test 5438 Bundle0679.v6 (EdenMoment.prices 5438) pk5438.result = true := by decide +kernel
theorem ok5438 : Done EdenMoment.prices 5438 := ⟨Bundle0679.v6,pk5438,check5438⟩

private noncomputable def pk5439 : Packet EdenMoment.prices 5439 Bundle0679.v7 :=
  witness% EdenMoment.prices 5439 Zone679.valid7 Bundle0679.v7
private theorem check5439 : test 5439 Bundle0679.v7 (EdenMoment.prices 5439) pk5439.result = true := by decide +kernel
theorem ok5439 : Done EdenMoment.prices 5439 := ⟨Bundle0679.v7,pk5439,check5439⟩
theorem ready : Complete prices 5436 5440 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5436) (EdenMoment.single ok5437)) (EdenMoment.merge (EdenMoment.single ok5438) (EdenMoment.single ok5439)))
end TiltSeg1359
#print axioms TiltSeg1359.ready
