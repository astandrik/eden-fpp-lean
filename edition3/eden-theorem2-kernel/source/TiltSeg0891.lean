import TiltDB
import TiltImport
import Zone0445
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0891

private noncomputable def pk3564 : Packet EdenMoment.prices 3564 Bundle0445.v4 :=
  witness% EdenMoment.prices 3564 Zone445.valid4 Bundle0445.v4
private theorem check3564 : test 3564 Bundle0445.v4 (EdenMoment.prices 3564) pk3564.result = true := by decide +kernel
theorem ok3564 : Done EdenMoment.prices 3564 := ⟨Bundle0445.v4,pk3564,check3564⟩

private noncomputable def pk3565 : Packet EdenMoment.prices 3565 Bundle0445.v5 :=
  witness% EdenMoment.prices 3565 Zone445.valid5 Bundle0445.v5
private theorem check3565 : test 3565 Bundle0445.v5 (EdenMoment.prices 3565) pk3565.result = true := by decide +kernel
theorem ok3565 : Done EdenMoment.prices 3565 := ⟨Bundle0445.v5,pk3565,check3565⟩

private noncomputable def pk3566 : Packet EdenMoment.prices 3566 Bundle0445.v6 :=
  witness% EdenMoment.prices 3566 Zone445.valid6 Bundle0445.v6
private theorem check3566 : test 3566 Bundle0445.v6 (EdenMoment.prices 3566) pk3566.result = true := by decide +kernel
theorem ok3566 : Done EdenMoment.prices 3566 := ⟨Bundle0445.v6,pk3566,check3566⟩

private noncomputable def pk3567 : Packet EdenMoment.prices 3567 Bundle0445.v7 :=
  witness% EdenMoment.prices 3567 Zone445.valid7 Bundle0445.v7
private theorem check3567 : test 3567 Bundle0445.v7 (EdenMoment.prices 3567) pk3567.result = true := by decide +kernel
theorem ok3567 : Done EdenMoment.prices 3567 := ⟨Bundle0445.v7,pk3567,check3567⟩
theorem ready : Complete prices 3564 3568 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3564) (EdenMoment.single ok3565)) (EdenMoment.merge (EdenMoment.single ok3566) (EdenMoment.single ok3567)))
end TiltSeg0891
#print axioms TiltSeg0891.ready
