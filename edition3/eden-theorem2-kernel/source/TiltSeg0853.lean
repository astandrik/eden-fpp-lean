import TiltDB
import TiltImport
import Zone0426
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0853

private noncomputable def pk3412 : Packet EdenMoment.prices 3412 Bundle0426.v4 :=
  witness% EdenMoment.prices 3412 Zone426.valid4 Bundle0426.v4
private theorem check3412 : test 3412 Bundle0426.v4 (EdenMoment.prices 3412) pk3412.result = true := by decide +kernel
theorem ok3412 : Done EdenMoment.prices 3412 := ⟨Bundle0426.v4,pk3412,check3412⟩

private noncomputable def pk3413 : Packet EdenMoment.prices 3413 Bundle0426.v5 :=
  witness% EdenMoment.prices 3413 Zone426.valid5 Bundle0426.v5
private theorem check3413 : test 3413 Bundle0426.v5 (EdenMoment.prices 3413) pk3413.result = true := by decide +kernel
theorem ok3413 : Done EdenMoment.prices 3413 := ⟨Bundle0426.v5,pk3413,check3413⟩

private noncomputable def pk3414 : Packet EdenMoment.prices 3414 Bundle0426.v6 :=
  witness% EdenMoment.prices 3414 Zone426.valid6 Bundle0426.v6
private theorem check3414 : test 3414 Bundle0426.v6 (EdenMoment.prices 3414) pk3414.result = true := by decide +kernel
theorem ok3414 : Done EdenMoment.prices 3414 := ⟨Bundle0426.v6,pk3414,check3414⟩

private noncomputable def pk3415 : Packet EdenMoment.prices 3415 Bundle0426.v7 :=
  witness% EdenMoment.prices 3415 Zone426.valid7 Bundle0426.v7
private theorem check3415 : test 3415 Bundle0426.v7 (EdenMoment.prices 3415) pk3415.result = true := by decide +kernel
theorem ok3415 : Done EdenMoment.prices 3415 := ⟨Bundle0426.v7,pk3415,check3415⟩
theorem ready : Complete prices 3412 3416 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3412) (EdenMoment.single ok3413)) (EdenMoment.merge (EdenMoment.single ok3414) (EdenMoment.single ok3415)))
end TiltSeg0853
#print axioms TiltSeg0853.ready
