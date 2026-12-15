import TiltDB
import TiltImport
import Zone0801
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1603

private noncomputable def pk6412 : Packet EdenMoment.prices 6412 Bundle0801.v4 :=
  witness% EdenMoment.prices 6412 Zone801.valid4 Bundle0801.v4
private theorem check6412 : test 6412 Bundle0801.v4 (EdenMoment.prices 6412) pk6412.result = true := by decide +kernel
theorem ok6412 : Done EdenMoment.prices 6412 := ⟨Bundle0801.v4,pk6412,check6412⟩

private noncomputable def pk6413 : Packet EdenMoment.prices 6413 Bundle0801.v5 :=
  witness% EdenMoment.prices 6413 Zone801.valid5 Bundle0801.v5
private theorem check6413 : test 6413 Bundle0801.v5 (EdenMoment.prices 6413) pk6413.result = true := by decide +kernel
theorem ok6413 : Done EdenMoment.prices 6413 := ⟨Bundle0801.v5,pk6413,check6413⟩

private noncomputable def pk6414 : Packet EdenMoment.prices 6414 Bundle0801.v6 :=
  witness% EdenMoment.prices 6414 Zone801.valid6 Bundle0801.v6
private theorem check6414 : test 6414 Bundle0801.v6 (EdenMoment.prices 6414) pk6414.result = true := by decide +kernel
theorem ok6414 : Done EdenMoment.prices 6414 := ⟨Bundle0801.v6,pk6414,check6414⟩

private noncomputable def pk6415 : Packet EdenMoment.prices 6415 Bundle0801.v7 :=
  witness% EdenMoment.prices 6415 Zone801.valid7 Bundle0801.v7
private theorem check6415 : test 6415 Bundle0801.v7 (EdenMoment.prices 6415) pk6415.result = true := by decide +kernel
theorem ok6415 : Done EdenMoment.prices 6415 := ⟨Bundle0801.v7,pk6415,check6415⟩
theorem ready : Complete prices 6412 6416 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6412) (EdenMoment.single ok6413)) (EdenMoment.merge (EdenMoment.single ok6414) (EdenMoment.single ok6415)))
end TiltSeg1603
#print axioms TiltSeg1603.ready
