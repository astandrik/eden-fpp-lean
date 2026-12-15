import TiltDB
import TiltImport
import Zone0403
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0806

private noncomputable def pk3224 : Packet EdenMoment.prices 3224 Bundle0403.v0 :=
  witness% EdenMoment.prices 3224 Zone403.valid0 Bundle0403.v0
private theorem check3224 : test 3224 Bundle0403.v0 (EdenMoment.prices 3224) pk3224.result = true := by decide +kernel
theorem ok3224 : Done EdenMoment.prices 3224 := ⟨Bundle0403.v0,pk3224,check3224⟩

private noncomputable def pk3225 : Packet EdenMoment.prices 3225 Bundle0403.v1 :=
  witness% EdenMoment.prices 3225 Zone403.valid1 Bundle0403.v1
private theorem check3225 : test 3225 Bundle0403.v1 (EdenMoment.prices 3225) pk3225.result = true := by decide +kernel
theorem ok3225 : Done EdenMoment.prices 3225 := ⟨Bundle0403.v1,pk3225,check3225⟩

private noncomputable def pk3226 : Packet EdenMoment.prices 3226 Bundle0403.v2 :=
  witness% EdenMoment.prices 3226 Zone403.valid2 Bundle0403.v2
private theorem check3226 : test 3226 Bundle0403.v2 (EdenMoment.prices 3226) pk3226.result = true := by decide +kernel
theorem ok3226 : Done EdenMoment.prices 3226 := ⟨Bundle0403.v2,pk3226,check3226⟩

private noncomputable def pk3227 : Packet EdenMoment.prices 3227 Bundle0403.v3 :=
  witness% EdenMoment.prices 3227 Zone403.valid3 Bundle0403.v3
private theorem check3227 : test 3227 Bundle0403.v3 (EdenMoment.prices 3227) pk3227.result = true := by decide +kernel
theorem ok3227 : Done EdenMoment.prices 3227 := ⟨Bundle0403.v3,pk3227,check3227⟩
theorem ready : Complete prices 3224 3228 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3224) (EdenMoment.single ok3225)) (EdenMoment.merge (EdenMoment.single ok3226) (EdenMoment.single ok3227)))
end TiltSeg0806
#print axioms TiltSeg0806.ready
