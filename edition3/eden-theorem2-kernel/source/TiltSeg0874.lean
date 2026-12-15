import TiltDB
import TiltImport
import Zone0437
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0874

private noncomputable def pk3496 : Packet EdenMoment.prices 3496 Bundle0437.v0 :=
  witness% EdenMoment.prices 3496 Zone437.valid0 Bundle0437.v0
private theorem check3496 : test 3496 Bundle0437.v0 (EdenMoment.prices 3496) pk3496.result = true := by decide +kernel
theorem ok3496 : Done EdenMoment.prices 3496 := ⟨Bundle0437.v0,pk3496,check3496⟩

private noncomputable def pk3497 : Packet EdenMoment.prices 3497 Bundle0437.v1 :=
  witness% EdenMoment.prices 3497 Zone437.valid1 Bundle0437.v1
private theorem check3497 : test 3497 Bundle0437.v1 (EdenMoment.prices 3497) pk3497.result = true := by decide +kernel
theorem ok3497 : Done EdenMoment.prices 3497 := ⟨Bundle0437.v1,pk3497,check3497⟩

private noncomputable def pk3498 : Packet EdenMoment.prices 3498 Bundle0437.v2 :=
  witness% EdenMoment.prices 3498 Zone437.valid2 Bundle0437.v2
private theorem check3498 : test 3498 Bundle0437.v2 (EdenMoment.prices 3498) pk3498.result = true := by decide +kernel
theorem ok3498 : Done EdenMoment.prices 3498 := ⟨Bundle0437.v2,pk3498,check3498⟩

private noncomputable def pk3499 : Packet EdenMoment.prices 3499 Bundle0437.v3 :=
  witness% EdenMoment.prices 3499 Zone437.valid3 Bundle0437.v3
private theorem check3499 : test 3499 Bundle0437.v3 (EdenMoment.prices 3499) pk3499.result = true := by decide +kernel
theorem ok3499 : Done EdenMoment.prices 3499 := ⟨Bundle0437.v3,pk3499,check3499⟩
theorem ready : Complete prices 3496 3500 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3496) (EdenMoment.single ok3497)) (EdenMoment.merge (EdenMoment.single ok3498) (EdenMoment.single ok3499)))
end TiltSeg0874
#print axioms TiltSeg0874.ready
