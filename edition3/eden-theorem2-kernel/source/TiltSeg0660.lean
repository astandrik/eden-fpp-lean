import TiltDB
import TiltImport
import Zone0330
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0660

private noncomputable def pk2640 : Packet EdenMoment.prices 2640 Bundle0330.v0 :=
  witness% EdenMoment.prices 2640 Zone330.valid0 Bundle0330.v0
private theorem check2640 : test 2640 Bundle0330.v0 (EdenMoment.prices 2640) pk2640.result = true := by decide +kernel
theorem ok2640 : Done EdenMoment.prices 2640 := ⟨Bundle0330.v0,pk2640,check2640⟩

private noncomputable def pk2641 : Packet EdenMoment.prices 2641 Bundle0330.v1 :=
  witness% EdenMoment.prices 2641 Zone330.valid1 Bundle0330.v1
private theorem check2641 : test 2641 Bundle0330.v1 (EdenMoment.prices 2641) pk2641.result = true := by decide +kernel
theorem ok2641 : Done EdenMoment.prices 2641 := ⟨Bundle0330.v1,pk2641,check2641⟩

private noncomputable def pk2642 : Packet EdenMoment.prices 2642 Bundle0330.v2 :=
  witness% EdenMoment.prices 2642 Zone330.valid2 Bundle0330.v2
private theorem check2642 : test 2642 Bundle0330.v2 (EdenMoment.prices 2642) pk2642.result = true := by decide +kernel
theorem ok2642 : Done EdenMoment.prices 2642 := ⟨Bundle0330.v2,pk2642,check2642⟩

private noncomputable def pk2643 : Packet EdenMoment.prices 2643 Bundle0330.v3 :=
  witness% EdenMoment.prices 2643 Zone330.valid3 Bundle0330.v3
private theorem check2643 : test 2643 Bundle0330.v3 (EdenMoment.prices 2643) pk2643.result = true := by decide +kernel
theorem ok2643 : Done EdenMoment.prices 2643 := ⟨Bundle0330.v3,pk2643,check2643⟩
theorem ready : Complete prices 2640 2644 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2640) (EdenMoment.single ok2641)) (EdenMoment.merge (EdenMoment.single ok2642) (EdenMoment.single ok2643)))
end TiltSeg0660
#print axioms TiltSeg0660.ready
