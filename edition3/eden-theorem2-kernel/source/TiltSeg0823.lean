import TiltDB
import TiltImport
import Zone0411
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0823

private noncomputable def pk3292 : Packet EdenMoment.prices 3292 Bundle0411.v4 :=
  witness% EdenMoment.prices 3292 Zone411.valid4 Bundle0411.v4
private theorem check3292 : test 3292 Bundle0411.v4 (EdenMoment.prices 3292) pk3292.result = true := by decide +kernel
theorem ok3292 : Done EdenMoment.prices 3292 := ⟨Bundle0411.v4,pk3292,check3292⟩

private noncomputable def pk3293 : Packet EdenMoment.prices 3293 Bundle0411.v5 :=
  witness% EdenMoment.prices 3293 Zone411.valid5 Bundle0411.v5
private theorem check3293 : test 3293 Bundle0411.v5 (EdenMoment.prices 3293) pk3293.result = true := by decide +kernel
theorem ok3293 : Done EdenMoment.prices 3293 := ⟨Bundle0411.v5,pk3293,check3293⟩

private noncomputable def pk3294 : Packet EdenMoment.prices 3294 Bundle0411.v6 :=
  witness% EdenMoment.prices 3294 Zone411.valid6 Bundle0411.v6
private theorem check3294 : test 3294 Bundle0411.v6 (EdenMoment.prices 3294) pk3294.result = true := by decide +kernel
theorem ok3294 : Done EdenMoment.prices 3294 := ⟨Bundle0411.v6,pk3294,check3294⟩

private noncomputable def pk3295 : Packet EdenMoment.prices 3295 Bundle0411.v7 :=
  witness% EdenMoment.prices 3295 Zone411.valid7 Bundle0411.v7
private theorem check3295 : test 3295 Bundle0411.v7 (EdenMoment.prices 3295) pk3295.result = true := by decide +kernel
theorem ok3295 : Done EdenMoment.prices 3295 := ⟨Bundle0411.v7,pk3295,check3295⟩
theorem ready : Complete prices 3292 3296 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3292) (EdenMoment.single ok3293)) (EdenMoment.merge (EdenMoment.single ok3294) (EdenMoment.single ok3295)))
end TiltSeg0823
#print axioms TiltSeg0823.ready
