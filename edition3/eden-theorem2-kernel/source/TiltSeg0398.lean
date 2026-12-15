import TiltDB
import TiltImport
import Zone0199
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0398

private noncomputable def pk1592 : Packet EdenMoment.prices 1592 Bundle0199.v0 :=
  witness% EdenMoment.prices 1592 Zone199.valid0 Bundle0199.v0
private theorem check1592 : test 1592 Bundle0199.v0 (EdenMoment.prices 1592) pk1592.result = true := by decide +kernel
theorem ok1592 : Done EdenMoment.prices 1592 := ⟨Bundle0199.v0,pk1592,check1592⟩

private noncomputable def pk1593 : Packet EdenMoment.prices 1593 Bundle0199.v1 :=
  witness% EdenMoment.prices 1593 Zone199.valid1 Bundle0199.v1
private theorem check1593 : test 1593 Bundle0199.v1 (EdenMoment.prices 1593) pk1593.result = true := by decide +kernel
theorem ok1593 : Done EdenMoment.prices 1593 := ⟨Bundle0199.v1,pk1593,check1593⟩

private noncomputable def pk1594 : Packet EdenMoment.prices 1594 Bundle0199.v2 :=
  witness% EdenMoment.prices 1594 Zone199.valid2 Bundle0199.v2
private theorem check1594 : test 1594 Bundle0199.v2 (EdenMoment.prices 1594) pk1594.result = true := by decide +kernel
theorem ok1594 : Done EdenMoment.prices 1594 := ⟨Bundle0199.v2,pk1594,check1594⟩

private noncomputable def pk1595 : Packet EdenMoment.prices 1595 Bundle0199.v3 :=
  witness% EdenMoment.prices 1595 Zone199.valid3 Bundle0199.v3
private theorem check1595 : test 1595 Bundle0199.v3 (EdenMoment.prices 1595) pk1595.result = true := by decide +kernel
theorem ok1595 : Done EdenMoment.prices 1595 := ⟨Bundle0199.v3,pk1595,check1595⟩
theorem ready : Complete prices 1592 1596 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1592) (EdenMoment.single ok1593)) (EdenMoment.merge (EdenMoment.single ok1594) (EdenMoment.single ok1595)))
end TiltSeg0398
#print axioms TiltSeg0398.ready
