import TiltDB
import TiltImport
import Zone0422
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0844

private noncomputable def pk3376 : Packet EdenMoment.prices 3376 Bundle0422.v0 :=
  witness% EdenMoment.prices 3376 Zone422.valid0 Bundle0422.v0
private theorem check3376 : test 3376 Bundle0422.v0 (EdenMoment.prices 3376) pk3376.result = true := by decide +kernel
theorem ok3376 : Done EdenMoment.prices 3376 := ⟨Bundle0422.v0,pk3376,check3376⟩

private noncomputable def pk3377 : Packet EdenMoment.prices 3377 Bundle0422.v1 :=
  witness% EdenMoment.prices 3377 Zone422.valid1 Bundle0422.v1
private theorem check3377 : test 3377 Bundle0422.v1 (EdenMoment.prices 3377) pk3377.result = true := by decide +kernel
theorem ok3377 : Done EdenMoment.prices 3377 := ⟨Bundle0422.v1,pk3377,check3377⟩

private noncomputable def pk3378 : Packet EdenMoment.prices 3378 Bundle0422.v2 :=
  witness% EdenMoment.prices 3378 Zone422.valid2 Bundle0422.v2
private theorem check3378 : test 3378 Bundle0422.v2 (EdenMoment.prices 3378) pk3378.result = true := by decide +kernel
theorem ok3378 : Done EdenMoment.prices 3378 := ⟨Bundle0422.v2,pk3378,check3378⟩

private noncomputable def pk3379 : Packet EdenMoment.prices 3379 Bundle0422.v3 :=
  witness% EdenMoment.prices 3379 Zone422.valid3 Bundle0422.v3
private theorem check3379 : test 3379 Bundle0422.v3 (EdenMoment.prices 3379) pk3379.result = true := by decide +kernel
theorem ok3379 : Done EdenMoment.prices 3379 := ⟨Bundle0422.v3,pk3379,check3379⟩
theorem ready : Complete prices 3376 3380 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3376) (EdenMoment.single ok3377)) (EdenMoment.merge (EdenMoment.single ok3378) (EdenMoment.single ok3379)))
end TiltSeg0844
#print axioms TiltSeg0844.ready
