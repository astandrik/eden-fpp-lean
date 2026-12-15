import TiltDB
import TiltImport
import Zone0074
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0148

private noncomputable def pk592 : Packet EdenMoment.prices 592 Bundle0074.v0 :=
  witness% EdenMoment.prices 592 Zone74.valid0 Bundle0074.v0
private theorem check592 : test 592 Bundle0074.v0 (EdenMoment.prices 592) pk592.result = true := by decide +kernel
theorem ok592 : Done EdenMoment.prices 592 := ⟨Bundle0074.v0,pk592,check592⟩

private noncomputable def pk593 : Packet EdenMoment.prices 593 Bundle0074.v1 :=
  witness% EdenMoment.prices 593 Zone74.valid1 Bundle0074.v1
private theorem check593 : test 593 Bundle0074.v1 (EdenMoment.prices 593) pk593.result = true := by decide +kernel
theorem ok593 : Done EdenMoment.prices 593 := ⟨Bundle0074.v1,pk593,check593⟩

private noncomputable def pk594 : Packet EdenMoment.prices 594 Bundle0074.v2 :=
  witness% EdenMoment.prices 594 Zone74.valid2 Bundle0074.v2
private theorem check594 : test 594 Bundle0074.v2 (EdenMoment.prices 594) pk594.result = true := by decide +kernel
theorem ok594 : Done EdenMoment.prices 594 := ⟨Bundle0074.v2,pk594,check594⟩

private noncomputable def pk595 : Packet EdenMoment.prices 595 Bundle0074.v3 :=
  witness% EdenMoment.prices 595 Zone74.valid3 Bundle0074.v3
private theorem check595 : test 595 Bundle0074.v3 (EdenMoment.prices 595) pk595.result = true := by decide +kernel
theorem ok595 : Done EdenMoment.prices 595 := ⟨Bundle0074.v3,pk595,check595⟩
theorem ready : Complete prices 592 596 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok592) (EdenMoment.single ok593)) (EdenMoment.merge (EdenMoment.single ok594) (EdenMoment.single ok595)))
end TiltSeg0148
#print axioms TiltSeg0148.ready
