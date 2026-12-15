import TiltDB
import TiltImport
import Zone0405
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0810

private noncomputable def pk3240 : Packet EdenMoment.prices 3240 Bundle0405.v0 :=
  witness% EdenMoment.prices 3240 Zone405.valid0 Bundle0405.v0
private theorem check3240 : test 3240 Bundle0405.v0 (EdenMoment.prices 3240) pk3240.result = true := by decide +kernel
theorem ok3240 : Done EdenMoment.prices 3240 := ⟨Bundle0405.v0,pk3240,check3240⟩

private noncomputable def pk3241 : Packet EdenMoment.prices 3241 Bundle0405.v1 :=
  witness% EdenMoment.prices 3241 Zone405.valid1 Bundle0405.v1
private theorem check3241 : test 3241 Bundle0405.v1 (EdenMoment.prices 3241) pk3241.result = true := by decide +kernel
theorem ok3241 : Done EdenMoment.prices 3241 := ⟨Bundle0405.v1,pk3241,check3241⟩

private noncomputable def pk3242 : Packet EdenMoment.prices 3242 Bundle0405.v2 :=
  witness% EdenMoment.prices 3242 Zone405.valid2 Bundle0405.v2
private theorem check3242 : test 3242 Bundle0405.v2 (EdenMoment.prices 3242) pk3242.result = true := by decide +kernel
theorem ok3242 : Done EdenMoment.prices 3242 := ⟨Bundle0405.v2,pk3242,check3242⟩

private noncomputable def pk3243 : Packet EdenMoment.prices 3243 Bundle0405.v3 :=
  witness% EdenMoment.prices 3243 Zone405.valid3 Bundle0405.v3
private theorem check3243 : test 3243 Bundle0405.v3 (EdenMoment.prices 3243) pk3243.result = true := by decide +kernel
theorem ok3243 : Done EdenMoment.prices 3243 := ⟨Bundle0405.v3,pk3243,check3243⟩
theorem ready : Complete prices 3240 3244 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3240) (EdenMoment.single ok3241)) (EdenMoment.merge (EdenMoment.single ok3242) (EdenMoment.single ok3243)))
end TiltSeg0810
#print axioms TiltSeg0810.ready
