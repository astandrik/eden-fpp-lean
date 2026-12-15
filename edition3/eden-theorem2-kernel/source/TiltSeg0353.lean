import TiltDB
import TiltImport
import Zone0176
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0353

private noncomputable def pk1412 : Packet EdenMoment.prices 1412 Bundle0176.v4 :=
  witness% EdenMoment.prices 1412 Zone176.valid4 Bundle0176.v4
private theorem check1412 : test 1412 Bundle0176.v4 (EdenMoment.prices 1412) pk1412.result = true := by decide +kernel
theorem ok1412 : Done EdenMoment.prices 1412 := ⟨Bundle0176.v4,pk1412,check1412⟩

private noncomputable def pk1413 : Packet EdenMoment.prices 1413 Bundle0176.v5 :=
  witness% EdenMoment.prices 1413 Zone176.valid5 Bundle0176.v5
private theorem check1413 : test 1413 Bundle0176.v5 (EdenMoment.prices 1413) pk1413.result = true := by decide +kernel
theorem ok1413 : Done EdenMoment.prices 1413 := ⟨Bundle0176.v5,pk1413,check1413⟩

private noncomputable def pk1414 : Packet EdenMoment.prices 1414 Bundle0176.v6 :=
  witness% EdenMoment.prices 1414 Zone176.valid6 Bundle0176.v6
private theorem check1414 : test 1414 Bundle0176.v6 (EdenMoment.prices 1414) pk1414.result = true := by decide +kernel
theorem ok1414 : Done EdenMoment.prices 1414 := ⟨Bundle0176.v6,pk1414,check1414⟩

private noncomputable def pk1415 : Packet EdenMoment.prices 1415 Bundle0176.v7 :=
  witness% EdenMoment.prices 1415 Zone176.valid7 Bundle0176.v7
private theorem check1415 : test 1415 Bundle0176.v7 (EdenMoment.prices 1415) pk1415.result = true := by decide +kernel
theorem ok1415 : Done EdenMoment.prices 1415 := ⟨Bundle0176.v7,pk1415,check1415⟩
theorem ready : Complete prices 1412 1416 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1412) (EdenMoment.single ok1413)) (EdenMoment.merge (EdenMoment.single ok1414) (EdenMoment.single ok1415)))
end TiltSeg0353
#print axioms TiltSeg0353.ready
