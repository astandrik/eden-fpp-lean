import TiltDB
import TiltImport
import Zone0693
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1387

private noncomputable def pk5548 : Packet EdenMoment.prices 5548 Bundle0693.v4 :=
  witness% EdenMoment.prices 5548 Zone693.valid4 Bundle0693.v4
private theorem check5548 : test 5548 Bundle0693.v4 (EdenMoment.prices 5548) pk5548.result = true := by decide +kernel
theorem ok5548 : Done EdenMoment.prices 5548 := ⟨Bundle0693.v4,pk5548,check5548⟩

private noncomputable def pk5549 : Packet EdenMoment.prices 5549 Bundle0693.v5 :=
  witness% EdenMoment.prices 5549 Zone693.valid5 Bundle0693.v5
private theorem check5549 : test 5549 Bundle0693.v5 (EdenMoment.prices 5549) pk5549.result = true := by decide +kernel
theorem ok5549 : Done EdenMoment.prices 5549 := ⟨Bundle0693.v5,pk5549,check5549⟩

private noncomputable def pk5550 : Packet EdenMoment.prices 5550 Bundle0693.v6 :=
  witness% EdenMoment.prices 5550 Zone693.valid6 Bundle0693.v6
private theorem check5550 : test 5550 Bundle0693.v6 (EdenMoment.prices 5550) pk5550.result = true := by decide +kernel
theorem ok5550 : Done EdenMoment.prices 5550 := ⟨Bundle0693.v6,pk5550,check5550⟩

private noncomputable def pk5551 : Packet EdenMoment.prices 5551 Bundle0693.v7 :=
  witness% EdenMoment.prices 5551 Zone693.valid7 Bundle0693.v7
private theorem check5551 : test 5551 Bundle0693.v7 (EdenMoment.prices 5551) pk5551.result = true := by decide +kernel
theorem ok5551 : Done EdenMoment.prices 5551 := ⟨Bundle0693.v7,pk5551,check5551⟩
theorem ready : Complete prices 5548 5552 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5548) (EdenMoment.single ok5549)) (EdenMoment.merge (EdenMoment.single ok5550) (EdenMoment.single ok5551)))
end TiltSeg1387
#print axioms TiltSeg1387.ready
