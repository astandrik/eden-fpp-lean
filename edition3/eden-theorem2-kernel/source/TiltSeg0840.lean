import TiltDB
import TiltImport
import Zone0420
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0840

private noncomputable def pk3360 : Packet EdenMoment.prices 3360 Bundle0420.v0 :=
  witness% EdenMoment.prices 3360 Zone420.valid0 Bundle0420.v0
private theorem check3360 : test 3360 Bundle0420.v0 (EdenMoment.prices 3360) pk3360.result = true := by decide +kernel
theorem ok3360 : Done EdenMoment.prices 3360 := ⟨Bundle0420.v0,pk3360,check3360⟩

private noncomputable def pk3361 : Packet EdenMoment.prices 3361 Bundle0420.v1 :=
  witness% EdenMoment.prices 3361 Zone420.valid1 Bundle0420.v1
private theorem check3361 : test 3361 Bundle0420.v1 (EdenMoment.prices 3361) pk3361.result = true := by decide +kernel
theorem ok3361 : Done EdenMoment.prices 3361 := ⟨Bundle0420.v1,pk3361,check3361⟩

private noncomputable def pk3362 : Packet EdenMoment.prices 3362 Bundle0420.v2 :=
  witness% EdenMoment.prices 3362 Zone420.valid2 Bundle0420.v2
private theorem check3362 : test 3362 Bundle0420.v2 (EdenMoment.prices 3362) pk3362.result = true := by decide +kernel
theorem ok3362 : Done EdenMoment.prices 3362 := ⟨Bundle0420.v2,pk3362,check3362⟩

private noncomputable def pk3363 : Packet EdenMoment.prices 3363 Bundle0420.v3 :=
  witness% EdenMoment.prices 3363 Zone420.valid3 Bundle0420.v3
private theorem check3363 : test 3363 Bundle0420.v3 (EdenMoment.prices 3363) pk3363.result = true := by decide +kernel
theorem ok3363 : Done EdenMoment.prices 3363 := ⟨Bundle0420.v3,pk3363,check3363⟩
theorem ready : Complete prices 3360 3364 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3360) (EdenMoment.single ok3361)) (EdenMoment.merge (EdenMoment.single ok3362) (EdenMoment.single ok3363)))
end TiltSeg0840
#print axioms TiltSeg0840.ready
