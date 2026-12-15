import TiltDB
import TiltImport
import Zone0068
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0137

private noncomputable def pk548 : Packet EdenMoment.prices 548 Bundle0068.v4 :=
  witness% EdenMoment.prices 548 Zone68.valid4 Bundle0068.v4
private theorem check548 : test 548 Bundle0068.v4 (EdenMoment.prices 548) pk548.result = true := by decide +kernel
theorem ok548 : Done EdenMoment.prices 548 := ⟨Bundle0068.v4,pk548,check548⟩

private noncomputable def pk549 : Packet EdenMoment.prices 549 Bundle0068.v5 :=
  witness% EdenMoment.prices 549 Zone68.valid5 Bundle0068.v5
private theorem check549 : test 549 Bundle0068.v5 (EdenMoment.prices 549) pk549.result = true := by decide +kernel
theorem ok549 : Done EdenMoment.prices 549 := ⟨Bundle0068.v5,pk549,check549⟩

private noncomputable def pk550 : Packet EdenMoment.prices 550 Bundle0068.v6 :=
  witness% EdenMoment.prices 550 Zone68.valid6 Bundle0068.v6
private theorem check550 : test 550 Bundle0068.v6 (EdenMoment.prices 550) pk550.result = true := by decide +kernel
theorem ok550 : Done EdenMoment.prices 550 := ⟨Bundle0068.v6,pk550,check550⟩

private noncomputable def pk551 : Packet EdenMoment.prices 551 Bundle0068.v7 :=
  witness% EdenMoment.prices 551 Zone68.valid7 Bundle0068.v7
private theorem check551 : test 551 Bundle0068.v7 (EdenMoment.prices 551) pk551.result = true := by decide +kernel
theorem ok551 : Done EdenMoment.prices 551 := ⟨Bundle0068.v7,pk551,check551⟩
theorem ready : Complete prices 548 552 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok548) (EdenMoment.single ok549)) (EdenMoment.merge (EdenMoment.single ok550) (EdenMoment.single ok551)))
end TiltSeg0137
#print axioms TiltSeg0137.ready
