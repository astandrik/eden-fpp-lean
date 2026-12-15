import TiltDB
import TiltImport
import Zone0324
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0648

private noncomputable def pk2592 : Packet EdenMoment.prices 2592 Bundle0324.v0 :=
  witness% EdenMoment.prices 2592 Zone324.valid0 Bundle0324.v0
private theorem check2592 : test 2592 Bundle0324.v0 (EdenMoment.prices 2592) pk2592.result = true := by decide +kernel
theorem ok2592 : Done EdenMoment.prices 2592 := ⟨Bundle0324.v0,pk2592,check2592⟩

private noncomputable def pk2593 : Packet EdenMoment.prices 2593 Bundle0324.v1 :=
  witness% EdenMoment.prices 2593 Zone324.valid1 Bundle0324.v1
private theorem check2593 : test 2593 Bundle0324.v1 (EdenMoment.prices 2593) pk2593.result = true := by decide +kernel
theorem ok2593 : Done EdenMoment.prices 2593 := ⟨Bundle0324.v1,pk2593,check2593⟩

private noncomputable def pk2594 : Packet EdenMoment.prices 2594 Bundle0324.v2 :=
  witness% EdenMoment.prices 2594 Zone324.valid2 Bundle0324.v2
private theorem check2594 : test 2594 Bundle0324.v2 (EdenMoment.prices 2594) pk2594.result = true := by decide +kernel
theorem ok2594 : Done EdenMoment.prices 2594 := ⟨Bundle0324.v2,pk2594,check2594⟩

private noncomputable def pk2595 : Packet EdenMoment.prices 2595 Bundle0324.v3 :=
  witness% EdenMoment.prices 2595 Zone324.valid3 Bundle0324.v3
private theorem check2595 : test 2595 Bundle0324.v3 (EdenMoment.prices 2595) pk2595.result = true := by decide +kernel
theorem ok2595 : Done EdenMoment.prices 2595 := ⟨Bundle0324.v3,pk2595,check2595⟩
theorem ready : Complete prices 2592 2596 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2592) (EdenMoment.single ok2593)) (EdenMoment.merge (EdenMoment.single ok2594) (EdenMoment.single ok2595)))
end TiltSeg0648
#print axioms TiltSeg0648.ready
