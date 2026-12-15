import TiltDB
import TiltImport
import Zone0417
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0834

private noncomputable def pk3336 : Packet EdenMoment.prices 3336 Bundle0417.v0 :=
  witness% EdenMoment.prices 3336 Zone417.valid0 Bundle0417.v0
private theorem check3336 : test 3336 Bundle0417.v0 (EdenMoment.prices 3336) pk3336.result = true := by decide +kernel
theorem ok3336 : Done EdenMoment.prices 3336 := ⟨Bundle0417.v0,pk3336,check3336⟩

private noncomputable def pk3337 : Packet EdenMoment.prices 3337 Bundle0417.v1 :=
  witness% EdenMoment.prices 3337 Zone417.valid1 Bundle0417.v1
private theorem check3337 : test 3337 Bundle0417.v1 (EdenMoment.prices 3337) pk3337.result = true := by decide +kernel
theorem ok3337 : Done EdenMoment.prices 3337 := ⟨Bundle0417.v1,pk3337,check3337⟩

private noncomputable def pk3338 : Packet EdenMoment.prices 3338 Bundle0417.v2 :=
  witness% EdenMoment.prices 3338 Zone417.valid2 Bundle0417.v2
private theorem check3338 : test 3338 Bundle0417.v2 (EdenMoment.prices 3338) pk3338.result = true := by decide +kernel
theorem ok3338 : Done EdenMoment.prices 3338 := ⟨Bundle0417.v2,pk3338,check3338⟩

private noncomputable def pk3339 : Packet EdenMoment.prices 3339 Bundle0417.v3 :=
  witness% EdenMoment.prices 3339 Zone417.valid3 Bundle0417.v3
private theorem check3339 : test 3339 Bundle0417.v3 (EdenMoment.prices 3339) pk3339.result = true := by decide +kernel
theorem ok3339 : Done EdenMoment.prices 3339 := ⟨Bundle0417.v3,pk3339,check3339⟩
theorem ready : Complete prices 3336 3340 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3336) (EdenMoment.single ok3337)) (EdenMoment.merge (EdenMoment.single ok3338) (EdenMoment.single ok3339)))
end TiltSeg0834
#print axioms TiltSeg0834.ready
