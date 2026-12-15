import TiltDB
import TiltImport
import Zone0321
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0642

private noncomputable def pk2568 : Packet EdenMoment.prices 2568 Bundle0321.v0 :=
  witness% EdenMoment.prices 2568 Zone321.valid0 Bundle0321.v0
private theorem check2568 : test 2568 Bundle0321.v0 (EdenMoment.prices 2568) pk2568.result = true := by decide +kernel
theorem ok2568 : Done EdenMoment.prices 2568 := ⟨Bundle0321.v0,pk2568,check2568⟩

private noncomputable def pk2569 : Packet EdenMoment.prices 2569 Bundle0321.v1 :=
  witness% EdenMoment.prices 2569 Zone321.valid1 Bundle0321.v1
private theorem check2569 : test 2569 Bundle0321.v1 (EdenMoment.prices 2569) pk2569.result = true := by decide +kernel
theorem ok2569 : Done EdenMoment.prices 2569 := ⟨Bundle0321.v1,pk2569,check2569⟩

private noncomputable def pk2570 : Packet EdenMoment.prices 2570 Bundle0321.v2 :=
  witness% EdenMoment.prices 2570 Zone321.valid2 Bundle0321.v2
private theorem check2570 : test 2570 Bundle0321.v2 (EdenMoment.prices 2570) pk2570.result = true := by decide +kernel
theorem ok2570 : Done EdenMoment.prices 2570 := ⟨Bundle0321.v2,pk2570,check2570⟩

private noncomputable def pk2571 : Packet EdenMoment.prices 2571 Bundle0321.v3 :=
  witness% EdenMoment.prices 2571 Zone321.valid3 Bundle0321.v3
private theorem check2571 : test 2571 Bundle0321.v3 (EdenMoment.prices 2571) pk2571.result = true := by decide +kernel
theorem ok2571 : Done EdenMoment.prices 2571 := ⟨Bundle0321.v3,pk2571,check2571⟩
theorem ready : Complete prices 2568 2572 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2568) (EdenMoment.single ok2569)) (EdenMoment.merge (EdenMoment.single ok2570) (EdenMoment.single ok2571)))
end TiltSeg0642
#print axioms TiltSeg0642.ready
