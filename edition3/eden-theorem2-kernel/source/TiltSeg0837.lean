import TiltDB
import TiltImport
import Zone0418
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0837

private noncomputable def pk3348 : Packet EdenMoment.prices 3348 Bundle0418.v4 :=
  witness% EdenMoment.prices 3348 Zone418.valid4 Bundle0418.v4
private theorem check3348 : test 3348 Bundle0418.v4 (EdenMoment.prices 3348) pk3348.result = true := by decide +kernel
theorem ok3348 : Done EdenMoment.prices 3348 := ⟨Bundle0418.v4,pk3348,check3348⟩

private noncomputable def pk3349 : Packet EdenMoment.prices 3349 Bundle0418.v5 :=
  witness% EdenMoment.prices 3349 Zone418.valid5 Bundle0418.v5
private theorem check3349 : test 3349 Bundle0418.v5 (EdenMoment.prices 3349) pk3349.result = true := by decide +kernel
theorem ok3349 : Done EdenMoment.prices 3349 := ⟨Bundle0418.v5,pk3349,check3349⟩

private noncomputable def pk3350 : Packet EdenMoment.prices 3350 Bundle0418.v6 :=
  witness% EdenMoment.prices 3350 Zone418.valid6 Bundle0418.v6
private theorem check3350 : test 3350 Bundle0418.v6 (EdenMoment.prices 3350) pk3350.result = true := by decide +kernel
theorem ok3350 : Done EdenMoment.prices 3350 := ⟨Bundle0418.v6,pk3350,check3350⟩

private noncomputable def pk3351 : Packet EdenMoment.prices 3351 Bundle0418.v7 :=
  witness% EdenMoment.prices 3351 Zone418.valid7 Bundle0418.v7
private theorem check3351 : test 3351 Bundle0418.v7 (EdenMoment.prices 3351) pk3351.result = true := by decide +kernel
theorem ok3351 : Done EdenMoment.prices 3351 := ⟨Bundle0418.v7,pk3351,check3351⟩
theorem ready : Complete prices 3348 3352 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3348) (EdenMoment.single ok3349)) (EdenMoment.merge (EdenMoment.single ok3350) (EdenMoment.single ok3351)))
end TiltSeg0837
#print axioms TiltSeg0837.ready
