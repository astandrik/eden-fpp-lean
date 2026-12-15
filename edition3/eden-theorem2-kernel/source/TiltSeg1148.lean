import TiltDB
import TiltImport
import Zone0574
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1148

private noncomputable def pk4592 : Packet EdenMoment.prices 4592 Bundle0574.v0 :=
  witness% EdenMoment.prices 4592 Zone574.valid0 Bundle0574.v0
private theorem check4592 : test 4592 Bundle0574.v0 (EdenMoment.prices 4592) pk4592.result = true := by decide +kernel
theorem ok4592 : Done EdenMoment.prices 4592 := ⟨Bundle0574.v0,pk4592,check4592⟩

private noncomputable def pk4593 : Packet EdenMoment.prices 4593 Bundle0574.v1 :=
  witness% EdenMoment.prices 4593 Zone574.valid1 Bundle0574.v1
private theorem check4593 : test 4593 Bundle0574.v1 (EdenMoment.prices 4593) pk4593.result = true := by decide +kernel
theorem ok4593 : Done EdenMoment.prices 4593 := ⟨Bundle0574.v1,pk4593,check4593⟩

private noncomputable def pk4594 : Packet EdenMoment.prices 4594 Bundle0574.v2 :=
  witness% EdenMoment.prices 4594 Zone574.valid2 Bundle0574.v2
private theorem check4594 : test 4594 Bundle0574.v2 (EdenMoment.prices 4594) pk4594.result = true := by decide +kernel
theorem ok4594 : Done EdenMoment.prices 4594 := ⟨Bundle0574.v2,pk4594,check4594⟩

private noncomputable def pk4595 : Packet EdenMoment.prices 4595 Bundle0574.v3 :=
  witness% EdenMoment.prices 4595 Zone574.valid3 Bundle0574.v3
private theorem check4595 : test 4595 Bundle0574.v3 (EdenMoment.prices 4595) pk4595.result = true := by decide +kernel
theorem ok4595 : Done EdenMoment.prices 4595 := ⟨Bundle0574.v3,pk4595,check4595⟩
theorem ready : Complete prices 4592 4596 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4592) (EdenMoment.single ok4593)) (EdenMoment.merge (EdenMoment.single ok4594) (EdenMoment.single ok4595)))
end TiltSeg1148
#print axioms TiltSeg1148.ready
