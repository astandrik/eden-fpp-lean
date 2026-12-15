import TiltDB
import TiltImport
import Zone0455
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0910

private noncomputable def pk3640 : Packet EdenMoment.prices 3640 Bundle0455.v0 :=
  witness% EdenMoment.prices 3640 Zone455.valid0 Bundle0455.v0
private theorem check3640 : test 3640 Bundle0455.v0 (EdenMoment.prices 3640) pk3640.result = true := by decide +kernel
theorem ok3640 : Done EdenMoment.prices 3640 := ⟨Bundle0455.v0,pk3640,check3640⟩

private noncomputable def pk3641 : Packet EdenMoment.prices 3641 Bundle0455.v1 :=
  witness% EdenMoment.prices 3641 Zone455.valid1 Bundle0455.v1
private theorem check3641 : test 3641 Bundle0455.v1 (EdenMoment.prices 3641) pk3641.result = true := by decide +kernel
theorem ok3641 : Done EdenMoment.prices 3641 := ⟨Bundle0455.v1,pk3641,check3641⟩

private noncomputable def pk3642 : Packet EdenMoment.prices 3642 Bundle0455.v2 :=
  witness% EdenMoment.prices 3642 Zone455.valid2 Bundle0455.v2
private theorem check3642 : test 3642 Bundle0455.v2 (EdenMoment.prices 3642) pk3642.result = true := by decide +kernel
theorem ok3642 : Done EdenMoment.prices 3642 := ⟨Bundle0455.v2,pk3642,check3642⟩

private noncomputable def pk3643 : Packet EdenMoment.prices 3643 Bundle0455.v3 :=
  witness% EdenMoment.prices 3643 Zone455.valid3 Bundle0455.v3
private theorem check3643 : test 3643 Bundle0455.v3 (EdenMoment.prices 3643) pk3643.result = true := by decide +kernel
theorem ok3643 : Done EdenMoment.prices 3643 := ⟨Bundle0455.v3,pk3643,check3643⟩
theorem ready : Complete prices 3640 3644 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3640) (EdenMoment.single ok3641)) (EdenMoment.merge (EdenMoment.single ok3642) (EdenMoment.single ok3643)))
end TiltSeg0910
#print axioms TiltSeg0910.ready
