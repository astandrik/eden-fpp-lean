import TiltDB
import TiltImport
import Zone0577
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1155

private noncomputable def pk4620 : Packet EdenMoment.prices 4620 Bundle0577.v4 :=
  witness% EdenMoment.prices 4620 Zone577.valid4 Bundle0577.v4
private theorem check4620 : test 4620 Bundle0577.v4 (EdenMoment.prices 4620) pk4620.result = true := by decide +kernel
theorem ok4620 : Done EdenMoment.prices 4620 := ⟨Bundle0577.v4,pk4620,check4620⟩

private noncomputable def pk4621 : Packet EdenMoment.prices 4621 Bundle0577.v5 :=
  witness% EdenMoment.prices 4621 Zone577.valid5 Bundle0577.v5
private theorem check4621 : test 4621 Bundle0577.v5 (EdenMoment.prices 4621) pk4621.result = true := by decide +kernel
theorem ok4621 : Done EdenMoment.prices 4621 := ⟨Bundle0577.v5,pk4621,check4621⟩

private noncomputable def pk4622 : Packet EdenMoment.prices 4622 Bundle0577.v6 :=
  witness% EdenMoment.prices 4622 Zone577.valid6 Bundle0577.v6
private theorem check4622 : test 4622 Bundle0577.v6 (EdenMoment.prices 4622) pk4622.result = true := by decide +kernel
theorem ok4622 : Done EdenMoment.prices 4622 := ⟨Bundle0577.v6,pk4622,check4622⟩

private noncomputable def pk4623 : Packet EdenMoment.prices 4623 Bundle0577.v7 :=
  witness% EdenMoment.prices 4623 Zone577.valid7 Bundle0577.v7
private theorem check4623 : test 4623 Bundle0577.v7 (EdenMoment.prices 4623) pk4623.result = true := by decide +kernel
theorem ok4623 : Done EdenMoment.prices 4623 := ⟨Bundle0577.v7,pk4623,check4623⟩
theorem ready : Complete prices 4620 4624 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4620) (EdenMoment.single ok4621)) (EdenMoment.merge (EdenMoment.single ok4622) (EdenMoment.single ok4623)))
end TiltSeg1155
#print axioms TiltSeg1155.ready
