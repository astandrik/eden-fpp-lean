import TiltDB
import TiltImport
import Zone0419
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0838

private noncomputable def pk3352 : Packet EdenMoment.prices 3352 Bundle0419.v0 :=
  witness% EdenMoment.prices 3352 Zone419.valid0 Bundle0419.v0
private theorem check3352 : test 3352 Bundle0419.v0 (EdenMoment.prices 3352) pk3352.result = true := by decide +kernel
theorem ok3352 : Done EdenMoment.prices 3352 := ⟨Bundle0419.v0,pk3352,check3352⟩

private noncomputable def pk3353 : Packet EdenMoment.prices 3353 Bundle0419.v1 :=
  witness% EdenMoment.prices 3353 Zone419.valid1 Bundle0419.v1
private theorem check3353 : test 3353 Bundle0419.v1 (EdenMoment.prices 3353) pk3353.result = true := by decide +kernel
theorem ok3353 : Done EdenMoment.prices 3353 := ⟨Bundle0419.v1,pk3353,check3353⟩

private noncomputable def pk3354 : Packet EdenMoment.prices 3354 Bundle0419.v2 :=
  witness% EdenMoment.prices 3354 Zone419.valid2 Bundle0419.v2
private theorem check3354 : test 3354 Bundle0419.v2 (EdenMoment.prices 3354) pk3354.result = true := by decide +kernel
theorem ok3354 : Done EdenMoment.prices 3354 := ⟨Bundle0419.v2,pk3354,check3354⟩

private noncomputable def pk3355 : Packet EdenMoment.prices 3355 Bundle0419.v3 :=
  witness% EdenMoment.prices 3355 Zone419.valid3 Bundle0419.v3
private theorem check3355 : test 3355 Bundle0419.v3 (EdenMoment.prices 3355) pk3355.result = true := by decide +kernel
theorem ok3355 : Done EdenMoment.prices 3355 := ⟨Bundle0419.v3,pk3355,check3355⟩
theorem ready : Complete prices 3352 3356 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3352) (EdenMoment.single ok3353)) (EdenMoment.merge (EdenMoment.single ok3354) (EdenMoment.single ok3355)))
end TiltSeg0838
#print axioms TiltSeg0838.ready
