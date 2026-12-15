import TiltDB
import TiltImport
import Zone0432
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0864

private noncomputable def pk3456 : Packet EdenMoment.prices 3456 Bundle0432.v0 :=
  witness% EdenMoment.prices 3456 Zone432.valid0 Bundle0432.v0
private theorem check3456 : test 3456 Bundle0432.v0 (EdenMoment.prices 3456) pk3456.result = true := by decide +kernel
theorem ok3456 : Done EdenMoment.prices 3456 := ⟨Bundle0432.v0,pk3456,check3456⟩

private noncomputable def pk3457 : Packet EdenMoment.prices 3457 Bundle0432.v1 :=
  witness% EdenMoment.prices 3457 Zone432.valid1 Bundle0432.v1
private theorem check3457 : test 3457 Bundle0432.v1 (EdenMoment.prices 3457) pk3457.result = true := by decide +kernel
theorem ok3457 : Done EdenMoment.prices 3457 := ⟨Bundle0432.v1,pk3457,check3457⟩

private noncomputable def pk3458 : Packet EdenMoment.prices 3458 Bundle0432.v2 :=
  witness% EdenMoment.prices 3458 Zone432.valid2 Bundle0432.v2
private theorem check3458 : test 3458 Bundle0432.v2 (EdenMoment.prices 3458) pk3458.result = true := by decide +kernel
theorem ok3458 : Done EdenMoment.prices 3458 := ⟨Bundle0432.v2,pk3458,check3458⟩

private noncomputable def pk3459 : Packet EdenMoment.prices 3459 Bundle0432.v3 :=
  witness% EdenMoment.prices 3459 Zone432.valid3 Bundle0432.v3
private theorem check3459 : test 3459 Bundle0432.v3 (EdenMoment.prices 3459) pk3459.result = true := by decide +kernel
theorem ok3459 : Done EdenMoment.prices 3459 := ⟨Bundle0432.v3,pk3459,check3459⟩
theorem ready : Complete prices 3456 3460 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3456) (EdenMoment.single ok3457)) (EdenMoment.merge (EdenMoment.single ok3458) (EdenMoment.single ok3459)))
end TiltSeg0864
#print axioms TiltSeg0864.ready
