import TiltDB
import TiltImport
import Zone0405
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0811

private noncomputable def pk3244 : Packet EdenMoment.prices 3244 Bundle0405.v4 :=
  witness% EdenMoment.prices 3244 Zone405.valid4 Bundle0405.v4
private theorem check3244 : test 3244 Bundle0405.v4 (EdenMoment.prices 3244) pk3244.result = true := by decide +kernel
theorem ok3244 : Done EdenMoment.prices 3244 := ⟨Bundle0405.v4,pk3244,check3244⟩

private noncomputable def pk3245 : Packet EdenMoment.prices 3245 Bundle0405.v5 :=
  witness% EdenMoment.prices 3245 Zone405.valid5 Bundle0405.v5
private theorem check3245 : test 3245 Bundle0405.v5 (EdenMoment.prices 3245) pk3245.result = true := by decide +kernel
theorem ok3245 : Done EdenMoment.prices 3245 := ⟨Bundle0405.v5,pk3245,check3245⟩

private noncomputable def pk3246 : Packet EdenMoment.prices 3246 Bundle0405.v6 :=
  witness% EdenMoment.prices 3246 Zone405.valid6 Bundle0405.v6
private theorem check3246 : test 3246 Bundle0405.v6 (EdenMoment.prices 3246) pk3246.result = true := by decide +kernel
theorem ok3246 : Done EdenMoment.prices 3246 := ⟨Bundle0405.v6,pk3246,check3246⟩

private noncomputable def pk3247 : Packet EdenMoment.prices 3247 Bundle0405.v7 :=
  witness% EdenMoment.prices 3247 Zone405.valid7 Bundle0405.v7
private theorem check3247 : test 3247 Bundle0405.v7 (EdenMoment.prices 3247) pk3247.result = true := by decide +kernel
theorem ok3247 : Done EdenMoment.prices 3247 := ⟨Bundle0405.v7,pk3247,check3247⟩
theorem ready : Complete prices 3244 3248 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3244) (EdenMoment.single ok3245)) (EdenMoment.merge (EdenMoment.single ok3246) (EdenMoment.single ok3247)))
end TiltSeg0811
#print axioms TiltSeg0811.ready
