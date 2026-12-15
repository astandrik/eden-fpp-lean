import TiltDB
import TiltImport
import Zone0435
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0870

private noncomputable def pk3480 : Packet EdenMoment.prices 3480 Bundle0435.v0 :=
  witness% EdenMoment.prices 3480 Zone435.valid0 Bundle0435.v0
private theorem check3480 : test 3480 Bundle0435.v0 (EdenMoment.prices 3480) pk3480.result = true := by decide +kernel
theorem ok3480 : Done EdenMoment.prices 3480 := ⟨Bundle0435.v0,pk3480,check3480⟩

private noncomputable def pk3481 : Packet EdenMoment.prices 3481 Bundle0435.v1 :=
  witness% EdenMoment.prices 3481 Zone435.valid1 Bundle0435.v1
private theorem check3481 : test 3481 Bundle0435.v1 (EdenMoment.prices 3481) pk3481.result = true := by decide +kernel
theorem ok3481 : Done EdenMoment.prices 3481 := ⟨Bundle0435.v1,pk3481,check3481⟩

private noncomputable def pk3482 : Packet EdenMoment.prices 3482 Bundle0435.v2 :=
  witness% EdenMoment.prices 3482 Zone435.valid2 Bundle0435.v2
private theorem check3482 : test 3482 Bundle0435.v2 (EdenMoment.prices 3482) pk3482.result = true := by decide +kernel
theorem ok3482 : Done EdenMoment.prices 3482 := ⟨Bundle0435.v2,pk3482,check3482⟩

private noncomputable def pk3483 : Packet EdenMoment.prices 3483 Bundle0435.v3 :=
  witness% EdenMoment.prices 3483 Zone435.valid3 Bundle0435.v3
private theorem check3483 : test 3483 Bundle0435.v3 (EdenMoment.prices 3483) pk3483.result = true := by decide +kernel
theorem ok3483 : Done EdenMoment.prices 3483 := ⟨Bundle0435.v3,pk3483,check3483⟩
theorem ready : Complete prices 3480 3484 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3480) (EdenMoment.single ok3481)) (EdenMoment.merge (EdenMoment.single ok3482) (EdenMoment.single ok3483)))
end TiltSeg0870
#print axioms TiltSeg0870.ready
