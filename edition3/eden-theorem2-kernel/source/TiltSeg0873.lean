import TiltDB
import TiltImport
import Zone0436
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0873

private noncomputable def pk3492 : Packet EdenMoment.prices 3492 Bundle0436.v4 :=
  witness% EdenMoment.prices 3492 Zone436.valid4 Bundle0436.v4
private theorem check3492 : test 3492 Bundle0436.v4 (EdenMoment.prices 3492) pk3492.result = true := by decide +kernel
theorem ok3492 : Done EdenMoment.prices 3492 := ⟨Bundle0436.v4,pk3492,check3492⟩

private noncomputable def pk3493 : Packet EdenMoment.prices 3493 Bundle0436.v5 :=
  witness% EdenMoment.prices 3493 Zone436.valid5 Bundle0436.v5
private theorem check3493 : test 3493 Bundle0436.v5 (EdenMoment.prices 3493) pk3493.result = true := by decide +kernel
theorem ok3493 : Done EdenMoment.prices 3493 := ⟨Bundle0436.v5,pk3493,check3493⟩

private noncomputable def pk3494 : Packet EdenMoment.prices 3494 Bundle0436.v6 :=
  witness% EdenMoment.prices 3494 Zone436.valid6 Bundle0436.v6
private theorem check3494 : test 3494 Bundle0436.v6 (EdenMoment.prices 3494) pk3494.result = true := by decide +kernel
theorem ok3494 : Done EdenMoment.prices 3494 := ⟨Bundle0436.v6,pk3494,check3494⟩

private noncomputable def pk3495 : Packet EdenMoment.prices 3495 Bundle0436.v7 :=
  witness% EdenMoment.prices 3495 Zone436.valid7 Bundle0436.v7
private theorem check3495 : test 3495 Bundle0436.v7 (EdenMoment.prices 3495) pk3495.result = true := by decide +kernel
theorem ok3495 : Done EdenMoment.prices 3495 := ⟨Bundle0436.v7,pk3495,check3495⟩
theorem ready : Complete prices 3492 3496 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3492) (EdenMoment.single ok3493)) (EdenMoment.merge (EdenMoment.single ok3494) (EdenMoment.single ok3495)))
end TiltSeg0873
#print axioms TiltSeg0873.ready
