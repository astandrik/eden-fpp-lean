import TiltDB
import TiltImport
import Zone0449
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0898

private noncomputable def pk3592 : Packet EdenMoment.prices 3592 Bundle0449.v0 :=
  witness% EdenMoment.prices 3592 Zone449.valid0 Bundle0449.v0
private theorem check3592 : test 3592 Bundle0449.v0 (EdenMoment.prices 3592) pk3592.result = true := by decide +kernel
theorem ok3592 : Done EdenMoment.prices 3592 := ⟨Bundle0449.v0,pk3592,check3592⟩

private noncomputable def pk3593 : Packet EdenMoment.prices 3593 Bundle0449.v1 :=
  witness% EdenMoment.prices 3593 Zone449.valid1 Bundle0449.v1
private theorem check3593 : test 3593 Bundle0449.v1 (EdenMoment.prices 3593) pk3593.result = true := by decide +kernel
theorem ok3593 : Done EdenMoment.prices 3593 := ⟨Bundle0449.v1,pk3593,check3593⟩

private noncomputable def pk3594 : Packet EdenMoment.prices 3594 Bundle0449.v2 :=
  witness% EdenMoment.prices 3594 Zone449.valid2 Bundle0449.v2
private theorem check3594 : test 3594 Bundle0449.v2 (EdenMoment.prices 3594) pk3594.result = true := by decide +kernel
theorem ok3594 : Done EdenMoment.prices 3594 := ⟨Bundle0449.v2,pk3594,check3594⟩

private noncomputable def pk3595 : Packet EdenMoment.prices 3595 Bundle0449.v3 :=
  witness% EdenMoment.prices 3595 Zone449.valid3 Bundle0449.v3
private theorem check3595 : test 3595 Bundle0449.v3 (EdenMoment.prices 3595) pk3595.result = true := by decide +kernel
theorem ok3595 : Done EdenMoment.prices 3595 := ⟨Bundle0449.v3,pk3595,check3595⟩
theorem ready : Complete prices 3592 3596 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3592) (EdenMoment.single ok3593)) (EdenMoment.merge (EdenMoment.single ok3594) (EdenMoment.single ok3595)))
end TiltSeg0898
#print axioms TiltSeg0898.ready
