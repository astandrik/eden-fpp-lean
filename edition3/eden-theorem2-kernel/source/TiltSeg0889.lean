import TiltDB
import TiltImport
import Zone0444
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0889

private noncomputable def pk3556 : Packet EdenMoment.prices 3556 Bundle0444.v4 :=
  witness% EdenMoment.prices 3556 Zone444.valid4 Bundle0444.v4
private theorem check3556 : test 3556 Bundle0444.v4 (EdenMoment.prices 3556) pk3556.result = true := by decide +kernel
theorem ok3556 : Done EdenMoment.prices 3556 := ⟨Bundle0444.v4,pk3556,check3556⟩

private noncomputable def pk3557 : Packet EdenMoment.prices 3557 Bundle0444.v5 :=
  witness% EdenMoment.prices 3557 Zone444.valid5 Bundle0444.v5
private theorem check3557 : test 3557 Bundle0444.v5 (EdenMoment.prices 3557) pk3557.result = true := by decide +kernel
theorem ok3557 : Done EdenMoment.prices 3557 := ⟨Bundle0444.v5,pk3557,check3557⟩

private noncomputable def pk3558 : Packet EdenMoment.prices 3558 Bundle0444.v6 :=
  witness% EdenMoment.prices 3558 Zone444.valid6 Bundle0444.v6
private theorem check3558 : test 3558 Bundle0444.v6 (EdenMoment.prices 3558) pk3558.result = true := by decide +kernel
theorem ok3558 : Done EdenMoment.prices 3558 := ⟨Bundle0444.v6,pk3558,check3558⟩

private noncomputable def pk3559 : Packet EdenMoment.prices 3559 Bundle0444.v7 :=
  witness% EdenMoment.prices 3559 Zone444.valid7 Bundle0444.v7
private theorem check3559 : test 3559 Bundle0444.v7 (EdenMoment.prices 3559) pk3559.result = true := by decide +kernel
theorem ok3559 : Done EdenMoment.prices 3559 := ⟨Bundle0444.v7,pk3559,check3559⟩
theorem ready : Complete prices 3556 3560 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3556) (EdenMoment.single ok3557)) (EdenMoment.merge (EdenMoment.single ok3558) (EdenMoment.single ok3559)))
end TiltSeg0889
#print axioms TiltSeg0889.ready
