import TiltDB
import TiltImport
import Zone0202
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0405

private noncomputable def pk1620 : Packet EdenMoment.prices 1620 Bundle0202.v4 :=
  witness% EdenMoment.prices 1620 Zone202.valid4 Bundle0202.v4
private theorem check1620 : test 1620 Bundle0202.v4 (EdenMoment.prices 1620) pk1620.result = true := by decide +kernel
theorem ok1620 : Done EdenMoment.prices 1620 := ⟨Bundle0202.v4,pk1620,check1620⟩

private noncomputable def pk1621 : Packet EdenMoment.prices 1621 Bundle0202.v5 :=
  witness% EdenMoment.prices 1621 Zone202.valid5 Bundle0202.v5
private theorem check1621 : test 1621 Bundle0202.v5 (EdenMoment.prices 1621) pk1621.result = true := by decide +kernel
theorem ok1621 : Done EdenMoment.prices 1621 := ⟨Bundle0202.v5,pk1621,check1621⟩

private noncomputable def pk1622 : Packet EdenMoment.prices 1622 Bundle0202.v6 :=
  witness% EdenMoment.prices 1622 Zone202.valid6 Bundle0202.v6
private theorem check1622 : test 1622 Bundle0202.v6 (EdenMoment.prices 1622) pk1622.result = true := by decide +kernel
theorem ok1622 : Done EdenMoment.prices 1622 := ⟨Bundle0202.v6,pk1622,check1622⟩

private noncomputable def pk1623 : Packet EdenMoment.prices 1623 Bundle0202.v7 :=
  witness% EdenMoment.prices 1623 Zone202.valid7 Bundle0202.v7
private theorem check1623 : test 1623 Bundle0202.v7 (EdenMoment.prices 1623) pk1623.result = true := by decide +kernel
theorem ok1623 : Done EdenMoment.prices 1623 := ⟨Bundle0202.v7,pk1623,check1623⟩
theorem ready : Complete prices 1620 1624 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1620) (EdenMoment.single ok1621)) (EdenMoment.merge (EdenMoment.single ok1622) (EdenMoment.single ok1623)))
end TiltSeg0405
#print axioms TiltSeg0405.ready
