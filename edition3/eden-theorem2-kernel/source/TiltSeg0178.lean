import TiltDB
import TiltImport
import Zone0089
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0178

private noncomputable def pk712 : Packet EdenMoment.prices 712 Bundle0089.v0 :=
  witness% EdenMoment.prices 712 Zone89.valid0 Bundle0089.v0
private theorem check712 : test 712 Bundle0089.v0 (EdenMoment.prices 712) pk712.result = true := by decide +kernel
theorem ok712 : Done EdenMoment.prices 712 := ⟨Bundle0089.v0,pk712,check712⟩

private noncomputable def pk713 : Packet EdenMoment.prices 713 Bundle0089.v1 :=
  witness% EdenMoment.prices 713 Zone89.valid1 Bundle0089.v1
private theorem check713 : test 713 Bundle0089.v1 (EdenMoment.prices 713) pk713.result = true := by decide +kernel
theorem ok713 : Done EdenMoment.prices 713 := ⟨Bundle0089.v1,pk713,check713⟩

private noncomputable def pk714 : Packet EdenMoment.prices 714 Bundle0089.v2 :=
  witness% EdenMoment.prices 714 Zone89.valid2 Bundle0089.v2
private theorem check714 : test 714 Bundle0089.v2 (EdenMoment.prices 714) pk714.result = true := by decide +kernel
theorem ok714 : Done EdenMoment.prices 714 := ⟨Bundle0089.v2,pk714,check714⟩

private noncomputable def pk715 : Packet EdenMoment.prices 715 Bundle0089.v3 :=
  witness% EdenMoment.prices 715 Zone89.valid3 Bundle0089.v3
private theorem check715 : test 715 Bundle0089.v3 (EdenMoment.prices 715) pk715.result = true := by decide +kernel
theorem ok715 : Done EdenMoment.prices 715 := ⟨Bundle0089.v3,pk715,check715⟩
theorem ready : Complete prices 712 716 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok712) (EdenMoment.single ok713)) (EdenMoment.merge (EdenMoment.single ok714) (EdenMoment.single ok715)))
end TiltSeg0178
#print axioms TiltSeg0178.ready
