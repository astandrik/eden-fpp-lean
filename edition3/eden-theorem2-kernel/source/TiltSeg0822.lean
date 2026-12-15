import TiltDB
import TiltImport
import Zone0411
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0822

private noncomputable def pk3288 : Packet EdenMoment.prices 3288 Bundle0411.v0 :=
  witness% EdenMoment.prices 3288 Zone411.valid0 Bundle0411.v0
private theorem check3288 : test 3288 Bundle0411.v0 (EdenMoment.prices 3288) pk3288.result = true := by decide +kernel
theorem ok3288 : Done EdenMoment.prices 3288 := ⟨Bundle0411.v0,pk3288,check3288⟩

private noncomputable def pk3289 : Packet EdenMoment.prices 3289 Bundle0411.v1 :=
  witness% EdenMoment.prices 3289 Zone411.valid1 Bundle0411.v1
private theorem check3289 : test 3289 Bundle0411.v1 (EdenMoment.prices 3289) pk3289.result = true := by decide +kernel
theorem ok3289 : Done EdenMoment.prices 3289 := ⟨Bundle0411.v1,pk3289,check3289⟩

private noncomputable def pk3290 : Packet EdenMoment.prices 3290 Bundle0411.v2 :=
  witness% EdenMoment.prices 3290 Zone411.valid2 Bundle0411.v2
private theorem check3290 : test 3290 Bundle0411.v2 (EdenMoment.prices 3290) pk3290.result = true := by decide +kernel
theorem ok3290 : Done EdenMoment.prices 3290 := ⟨Bundle0411.v2,pk3290,check3290⟩

private noncomputable def pk3291 : Packet EdenMoment.prices 3291 Bundle0411.v3 :=
  witness% EdenMoment.prices 3291 Zone411.valid3 Bundle0411.v3
private theorem check3291 : test 3291 Bundle0411.v3 (EdenMoment.prices 3291) pk3291.result = true := by decide +kernel
theorem ok3291 : Done EdenMoment.prices 3291 := ⟨Bundle0411.v3,pk3291,check3291⟩
theorem ready : Complete prices 3288 3292 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3288) (EdenMoment.single ok3289)) (EdenMoment.merge (EdenMoment.single ok3290) (EdenMoment.single ok3291)))
end TiltSeg0822
#print axioms TiltSeg0822.ready
