import TiltDB
import TiltImport
import Zone0699
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1398

private noncomputable def pk5592 : Packet EdenMoment.prices 5592 Bundle0699.v0 :=
  witness% EdenMoment.prices 5592 Zone699.valid0 Bundle0699.v0
private theorem check5592 : test 5592 Bundle0699.v0 (EdenMoment.prices 5592) pk5592.result = true := by decide +kernel
theorem ok5592 : Done EdenMoment.prices 5592 := ⟨Bundle0699.v0,pk5592,check5592⟩

private noncomputable def pk5593 : Packet EdenMoment.prices 5593 Bundle0699.v1 :=
  witness% EdenMoment.prices 5593 Zone699.valid1 Bundle0699.v1
private theorem check5593 : test 5593 Bundle0699.v1 (EdenMoment.prices 5593) pk5593.result = true := by decide +kernel
theorem ok5593 : Done EdenMoment.prices 5593 := ⟨Bundle0699.v1,pk5593,check5593⟩

private noncomputable def pk5594 : Packet EdenMoment.prices 5594 Bundle0699.v2 :=
  witness% EdenMoment.prices 5594 Zone699.valid2 Bundle0699.v2
private theorem check5594 : test 5594 Bundle0699.v2 (EdenMoment.prices 5594) pk5594.result = true := by decide +kernel
theorem ok5594 : Done EdenMoment.prices 5594 := ⟨Bundle0699.v2,pk5594,check5594⟩

private noncomputable def pk5595 : Packet EdenMoment.prices 5595 Bundle0699.v3 :=
  witness% EdenMoment.prices 5595 Zone699.valid3 Bundle0699.v3
private theorem check5595 : test 5595 Bundle0699.v3 (EdenMoment.prices 5595) pk5595.result = true := by decide +kernel
theorem ok5595 : Done EdenMoment.prices 5595 := ⟨Bundle0699.v3,pk5595,check5595⟩
theorem ready : Complete prices 5592 5596 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5592) (EdenMoment.single ok5593)) (EdenMoment.merge (EdenMoment.single ok5594) (EdenMoment.single ok5595)))
end TiltSeg1398
#print axioms TiltSeg1398.ready
