import TiltDB
import TiltImport
import Zone0443
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0887

private noncomputable def pk3548 : Packet EdenMoment.prices 3548 Bundle0443.v4 :=
  witness% EdenMoment.prices 3548 Zone443.valid4 Bundle0443.v4
private theorem check3548 : test 3548 Bundle0443.v4 (EdenMoment.prices 3548) pk3548.result = true := by decide +kernel
theorem ok3548 : Done EdenMoment.prices 3548 := ⟨Bundle0443.v4,pk3548,check3548⟩

private noncomputable def pk3549 : Packet EdenMoment.prices 3549 Bundle0443.v5 :=
  witness% EdenMoment.prices 3549 Zone443.valid5 Bundle0443.v5
private theorem check3549 : test 3549 Bundle0443.v5 (EdenMoment.prices 3549) pk3549.result = true := by decide +kernel
theorem ok3549 : Done EdenMoment.prices 3549 := ⟨Bundle0443.v5,pk3549,check3549⟩

private noncomputable def pk3550 : Packet EdenMoment.prices 3550 Bundle0443.v6 :=
  witness% EdenMoment.prices 3550 Zone443.valid6 Bundle0443.v6
private theorem check3550 : test 3550 Bundle0443.v6 (EdenMoment.prices 3550) pk3550.result = true := by decide +kernel
theorem ok3550 : Done EdenMoment.prices 3550 := ⟨Bundle0443.v6,pk3550,check3550⟩

private noncomputable def pk3551 : Packet EdenMoment.prices 3551 Bundle0443.v7 :=
  witness% EdenMoment.prices 3551 Zone443.valid7 Bundle0443.v7
private theorem check3551 : test 3551 Bundle0443.v7 (EdenMoment.prices 3551) pk3551.result = true := by decide +kernel
theorem ok3551 : Done EdenMoment.prices 3551 := ⟨Bundle0443.v7,pk3551,check3551⟩
theorem ready : Complete prices 3548 3552 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3548) (EdenMoment.single ok3549)) (EdenMoment.merge (EdenMoment.single ok3550) (EdenMoment.single ok3551)))
end TiltSeg0887
#print axioms TiltSeg0887.ready
