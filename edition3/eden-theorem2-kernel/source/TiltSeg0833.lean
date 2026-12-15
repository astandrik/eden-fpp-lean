import TiltDB
import TiltImport
import Zone0416
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0833

private noncomputable def pk3332 : Packet EdenMoment.prices 3332 Bundle0416.v4 :=
  witness% EdenMoment.prices 3332 Zone416.valid4 Bundle0416.v4
private theorem check3332 : test 3332 Bundle0416.v4 (EdenMoment.prices 3332) pk3332.result = true := by decide +kernel
theorem ok3332 : Done EdenMoment.prices 3332 := ⟨Bundle0416.v4,pk3332,check3332⟩

private noncomputable def pk3333 : Packet EdenMoment.prices 3333 Bundle0416.v5 :=
  witness% EdenMoment.prices 3333 Zone416.valid5 Bundle0416.v5
private theorem check3333 : test 3333 Bundle0416.v5 (EdenMoment.prices 3333) pk3333.result = true := by decide +kernel
theorem ok3333 : Done EdenMoment.prices 3333 := ⟨Bundle0416.v5,pk3333,check3333⟩

private noncomputable def pk3334 : Packet EdenMoment.prices 3334 Bundle0416.v6 :=
  witness% EdenMoment.prices 3334 Zone416.valid6 Bundle0416.v6
private theorem check3334 : test 3334 Bundle0416.v6 (EdenMoment.prices 3334) pk3334.result = true := by decide +kernel
theorem ok3334 : Done EdenMoment.prices 3334 := ⟨Bundle0416.v6,pk3334,check3334⟩

private noncomputable def pk3335 : Packet EdenMoment.prices 3335 Bundle0416.v7 :=
  witness% EdenMoment.prices 3335 Zone416.valid7 Bundle0416.v7
private theorem check3335 : test 3335 Bundle0416.v7 (EdenMoment.prices 3335) pk3335.result = true := by decide +kernel
theorem ok3335 : Done EdenMoment.prices 3335 := ⟨Bundle0416.v7,pk3335,check3335⟩
theorem ready : Complete prices 3332 3336 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3332) (EdenMoment.single ok3333)) (EdenMoment.merge (EdenMoment.single ok3334) (EdenMoment.single ok3335)))
end TiltSeg0833
#print axioms TiltSeg0833.ready
