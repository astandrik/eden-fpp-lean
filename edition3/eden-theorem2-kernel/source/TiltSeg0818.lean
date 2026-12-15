import TiltDB
import TiltImport
import Zone0409
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0818

private noncomputable def pk3272 : Packet EdenMoment.prices 3272 Bundle0409.v0 :=
  witness% EdenMoment.prices 3272 Zone409.valid0 Bundle0409.v0
private theorem check3272 : test 3272 Bundle0409.v0 (EdenMoment.prices 3272) pk3272.result = true := by decide +kernel
theorem ok3272 : Done EdenMoment.prices 3272 := ⟨Bundle0409.v0,pk3272,check3272⟩

private noncomputable def pk3273 : Packet EdenMoment.prices 3273 Bundle0409.v1 :=
  witness% EdenMoment.prices 3273 Zone409.valid1 Bundle0409.v1
private theorem check3273 : test 3273 Bundle0409.v1 (EdenMoment.prices 3273) pk3273.result = true := by decide +kernel
theorem ok3273 : Done EdenMoment.prices 3273 := ⟨Bundle0409.v1,pk3273,check3273⟩

private noncomputable def pk3274 : Packet EdenMoment.prices 3274 Bundle0409.v2 :=
  witness% EdenMoment.prices 3274 Zone409.valid2 Bundle0409.v2
private theorem check3274 : test 3274 Bundle0409.v2 (EdenMoment.prices 3274) pk3274.result = true := by decide +kernel
theorem ok3274 : Done EdenMoment.prices 3274 := ⟨Bundle0409.v2,pk3274,check3274⟩

private noncomputable def pk3275 : Packet EdenMoment.prices 3275 Bundle0409.v3 :=
  witness% EdenMoment.prices 3275 Zone409.valid3 Bundle0409.v3
private theorem check3275 : test 3275 Bundle0409.v3 (EdenMoment.prices 3275) pk3275.result = true := by decide +kernel
theorem ok3275 : Done EdenMoment.prices 3275 := ⟨Bundle0409.v3,pk3275,check3275⟩
theorem ready : Complete prices 3272 3276 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3272) (EdenMoment.single ok3273)) (EdenMoment.merge (EdenMoment.single ok3274) (EdenMoment.single ok3275)))
end TiltSeg0818
#print axioms TiltSeg0818.ready
