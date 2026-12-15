import TiltDB
import TiltImport
import Zone0426
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0852

private noncomputable def pk3408 : Packet EdenMoment.prices 3408 Bundle0426.v0 :=
  witness% EdenMoment.prices 3408 Zone426.valid0 Bundle0426.v0
private theorem check3408 : test 3408 Bundle0426.v0 (EdenMoment.prices 3408) pk3408.result = true := by decide +kernel
theorem ok3408 : Done EdenMoment.prices 3408 := ⟨Bundle0426.v0,pk3408,check3408⟩

private noncomputable def pk3409 : Packet EdenMoment.prices 3409 Bundle0426.v1 :=
  witness% EdenMoment.prices 3409 Zone426.valid1 Bundle0426.v1
private theorem check3409 : test 3409 Bundle0426.v1 (EdenMoment.prices 3409) pk3409.result = true := by decide +kernel
theorem ok3409 : Done EdenMoment.prices 3409 := ⟨Bundle0426.v1,pk3409,check3409⟩

private noncomputable def pk3410 : Packet EdenMoment.prices 3410 Bundle0426.v2 :=
  witness% EdenMoment.prices 3410 Zone426.valid2 Bundle0426.v2
private theorem check3410 : test 3410 Bundle0426.v2 (EdenMoment.prices 3410) pk3410.result = true := by decide +kernel
theorem ok3410 : Done EdenMoment.prices 3410 := ⟨Bundle0426.v2,pk3410,check3410⟩

private noncomputable def pk3411 : Packet EdenMoment.prices 3411 Bundle0426.v3 :=
  witness% EdenMoment.prices 3411 Zone426.valid3 Bundle0426.v3
private theorem check3411 : test 3411 Bundle0426.v3 (EdenMoment.prices 3411) pk3411.result = true := by decide +kernel
theorem ok3411 : Done EdenMoment.prices 3411 := ⟨Bundle0426.v3,pk3411,check3411⟩
theorem ready : Complete prices 3408 3412 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3408) (EdenMoment.single ok3409)) (EdenMoment.merge (EdenMoment.single ok3410) (EdenMoment.single ok3411)))
end TiltSeg0852
#print axioms TiltSeg0852.ready
