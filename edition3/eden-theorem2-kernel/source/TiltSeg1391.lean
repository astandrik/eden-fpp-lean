import TiltDB
import TiltImport
import Zone0695
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1391

private noncomputable def pk5564 : Packet EdenMoment.prices 5564 Bundle0695.v4 :=
  witness% EdenMoment.prices 5564 Zone695.valid4 Bundle0695.v4
private theorem check5564 : test 5564 Bundle0695.v4 (EdenMoment.prices 5564) pk5564.result = true := by decide +kernel
theorem ok5564 : Done EdenMoment.prices 5564 := ⟨Bundle0695.v4,pk5564,check5564⟩

private noncomputable def pk5565 : Packet EdenMoment.prices 5565 Bundle0695.v5 :=
  witness% EdenMoment.prices 5565 Zone695.valid5 Bundle0695.v5
private theorem check5565 : test 5565 Bundle0695.v5 (EdenMoment.prices 5565) pk5565.result = true := by decide +kernel
theorem ok5565 : Done EdenMoment.prices 5565 := ⟨Bundle0695.v5,pk5565,check5565⟩

private noncomputable def pk5566 : Packet EdenMoment.prices 5566 Bundle0695.v6 :=
  witness% EdenMoment.prices 5566 Zone695.valid6 Bundle0695.v6
private theorem check5566 : test 5566 Bundle0695.v6 (EdenMoment.prices 5566) pk5566.result = true := by decide +kernel
theorem ok5566 : Done EdenMoment.prices 5566 := ⟨Bundle0695.v6,pk5566,check5566⟩

private noncomputable def pk5567 : Packet EdenMoment.prices 5567 Bundle0695.v7 :=
  witness% EdenMoment.prices 5567 Zone695.valid7 Bundle0695.v7
private theorem check5567 : test 5567 Bundle0695.v7 (EdenMoment.prices 5567) pk5567.result = true := by decide +kernel
theorem ok5567 : Done EdenMoment.prices 5567 := ⟨Bundle0695.v7,pk5567,check5567⟩
theorem ready : Complete prices 5564 5568 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5564) (EdenMoment.single ok5565)) (EdenMoment.merge (EdenMoment.single ok5566) (EdenMoment.single ok5567)))
end TiltSeg1391
#print axioms TiltSeg1391.ready
