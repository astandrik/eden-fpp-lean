import TiltDB
import TiltImport
import Zone0070
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0141

private noncomputable def pk564 : Packet EdenMoment.prices 564 Bundle0070.v4 :=
  witness% EdenMoment.prices 564 Zone70.valid4 Bundle0070.v4
private theorem check564 : test 564 Bundle0070.v4 (EdenMoment.prices 564) pk564.result = true := by decide +kernel
theorem ok564 : Done EdenMoment.prices 564 := ⟨Bundle0070.v4,pk564,check564⟩

private noncomputable def pk565 : Packet EdenMoment.prices 565 Bundle0070.v5 :=
  witness% EdenMoment.prices 565 Zone70.valid5 Bundle0070.v5
private theorem check565 : test 565 Bundle0070.v5 (EdenMoment.prices 565) pk565.result = true := by decide +kernel
theorem ok565 : Done EdenMoment.prices 565 := ⟨Bundle0070.v5,pk565,check565⟩

private noncomputable def pk566 : Packet EdenMoment.prices 566 Bundle0070.v6 :=
  witness% EdenMoment.prices 566 Zone70.valid6 Bundle0070.v6
private theorem check566 : test 566 Bundle0070.v6 (EdenMoment.prices 566) pk566.result = true := by decide +kernel
theorem ok566 : Done EdenMoment.prices 566 := ⟨Bundle0070.v6,pk566,check566⟩

private noncomputable def pk567 : Packet EdenMoment.prices 567 Bundle0070.v7 :=
  witness% EdenMoment.prices 567 Zone70.valid7 Bundle0070.v7
private theorem check567 : test 567 Bundle0070.v7 (EdenMoment.prices 567) pk567.result = true := by decide +kernel
theorem ok567 : Done EdenMoment.prices 567 := ⟨Bundle0070.v7,pk567,check567⟩
theorem ready : Complete prices 564 568 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok564) (EdenMoment.single ok565)) (EdenMoment.merge (EdenMoment.single ok566) (EdenMoment.single ok567)))
end TiltSeg0141
#print axioms TiltSeg0141.ready
