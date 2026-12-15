import TiltDB
import TiltImport
import Zone0408
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0816

private noncomputable def pk3264 : Packet EdenMoment.prices 3264 Bundle0408.v0 :=
  witness% EdenMoment.prices 3264 Zone408.valid0 Bundle0408.v0
private theorem check3264 : test 3264 Bundle0408.v0 (EdenMoment.prices 3264) pk3264.result = true := by decide +kernel
theorem ok3264 : Done EdenMoment.prices 3264 := ⟨Bundle0408.v0,pk3264,check3264⟩

private noncomputable def pk3265 : Packet EdenMoment.prices 3265 Bundle0408.v1 :=
  witness% EdenMoment.prices 3265 Zone408.valid1 Bundle0408.v1
private theorem check3265 : test 3265 Bundle0408.v1 (EdenMoment.prices 3265) pk3265.result = true := by decide +kernel
theorem ok3265 : Done EdenMoment.prices 3265 := ⟨Bundle0408.v1,pk3265,check3265⟩

private noncomputable def pk3266 : Packet EdenMoment.prices 3266 Bundle0408.v2 :=
  witness% EdenMoment.prices 3266 Zone408.valid2 Bundle0408.v2
private theorem check3266 : test 3266 Bundle0408.v2 (EdenMoment.prices 3266) pk3266.result = true := by decide +kernel
theorem ok3266 : Done EdenMoment.prices 3266 := ⟨Bundle0408.v2,pk3266,check3266⟩

private noncomputable def pk3267 : Packet EdenMoment.prices 3267 Bundle0408.v3 :=
  witness% EdenMoment.prices 3267 Zone408.valid3 Bundle0408.v3
private theorem check3267 : test 3267 Bundle0408.v3 (EdenMoment.prices 3267) pk3267.result = true := by decide +kernel
theorem ok3267 : Done EdenMoment.prices 3267 := ⟨Bundle0408.v3,pk3267,check3267⟩
theorem ready : Complete prices 3264 3268 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3264) (EdenMoment.single ok3265)) (EdenMoment.merge (EdenMoment.single ok3266) (EdenMoment.single ok3267)))
end TiltSeg0816
#print axioms TiltSeg0816.ready
