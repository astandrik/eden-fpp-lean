import TiltDB
import TiltImport
import Zone0414
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0828

private noncomputable def pk3312 : Packet EdenMoment.prices 3312 Bundle0414.v0 :=
  witness% EdenMoment.prices 3312 Zone414.valid0 Bundle0414.v0
private theorem check3312 : test 3312 Bundle0414.v0 (EdenMoment.prices 3312) pk3312.result = true := by decide +kernel
theorem ok3312 : Done EdenMoment.prices 3312 := ⟨Bundle0414.v0,pk3312,check3312⟩

private noncomputable def pk3313 : Packet EdenMoment.prices 3313 Bundle0414.v1 :=
  witness% EdenMoment.prices 3313 Zone414.valid1 Bundle0414.v1
private theorem check3313 : test 3313 Bundle0414.v1 (EdenMoment.prices 3313) pk3313.result = true := by decide +kernel
theorem ok3313 : Done EdenMoment.prices 3313 := ⟨Bundle0414.v1,pk3313,check3313⟩

private noncomputable def pk3314 : Packet EdenMoment.prices 3314 Bundle0414.v2 :=
  witness% EdenMoment.prices 3314 Zone414.valid2 Bundle0414.v2
private theorem check3314 : test 3314 Bundle0414.v2 (EdenMoment.prices 3314) pk3314.result = true := by decide +kernel
theorem ok3314 : Done EdenMoment.prices 3314 := ⟨Bundle0414.v2,pk3314,check3314⟩

private noncomputable def pk3315 : Packet EdenMoment.prices 3315 Bundle0414.v3 :=
  witness% EdenMoment.prices 3315 Zone414.valid3 Bundle0414.v3
private theorem check3315 : test 3315 Bundle0414.v3 (EdenMoment.prices 3315) pk3315.result = true := by decide +kernel
theorem ok3315 : Done EdenMoment.prices 3315 := ⟨Bundle0414.v3,pk3315,check3315⟩
theorem ready : Complete prices 3312 3316 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3312) (EdenMoment.single ok3313)) (EdenMoment.merge (EdenMoment.single ok3314) (EdenMoment.single ok3315)))
end TiltSeg0828
#print axioms TiltSeg0828.ready
