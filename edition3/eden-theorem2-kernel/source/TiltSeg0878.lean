import TiltDB
import TiltImport
import Zone0439
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0878

private noncomputable def pk3512 : Packet EdenMoment.prices 3512 Bundle0439.v0 :=
  witness% EdenMoment.prices 3512 Zone439.valid0 Bundle0439.v0
private theorem check3512 : test 3512 Bundle0439.v0 (EdenMoment.prices 3512) pk3512.result = true := by decide +kernel
theorem ok3512 : Done EdenMoment.prices 3512 := ⟨Bundle0439.v0,pk3512,check3512⟩

private noncomputable def pk3513 : Packet EdenMoment.prices 3513 Bundle0439.v1 :=
  witness% EdenMoment.prices 3513 Zone439.valid1 Bundle0439.v1
private theorem check3513 : test 3513 Bundle0439.v1 (EdenMoment.prices 3513) pk3513.result = true := by decide +kernel
theorem ok3513 : Done EdenMoment.prices 3513 := ⟨Bundle0439.v1,pk3513,check3513⟩

private noncomputable def pk3514 : Packet EdenMoment.prices 3514 Bundle0439.v2 :=
  witness% EdenMoment.prices 3514 Zone439.valid2 Bundle0439.v2
private theorem check3514 : test 3514 Bundle0439.v2 (EdenMoment.prices 3514) pk3514.result = true := by decide +kernel
theorem ok3514 : Done EdenMoment.prices 3514 := ⟨Bundle0439.v2,pk3514,check3514⟩

private noncomputable def pk3515 : Packet EdenMoment.prices 3515 Bundle0439.v3 :=
  witness% EdenMoment.prices 3515 Zone439.valid3 Bundle0439.v3
private theorem check3515 : test 3515 Bundle0439.v3 (EdenMoment.prices 3515) pk3515.result = true := by decide +kernel
theorem ok3515 : Done EdenMoment.prices 3515 := ⟨Bundle0439.v3,pk3515,check3515⟩
theorem ready : Complete prices 3512 3516 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3512) (EdenMoment.single ok3513)) (EdenMoment.merge (EdenMoment.single ok3514) (EdenMoment.single ok3515)))
end TiltSeg0878
#print axioms TiltSeg0878.ready
