import TiltDB
import TiltImport
import Zone0551
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1103

private noncomputable def pk4412 : Packet EdenMoment.prices 4412 Bundle0551.v4 :=
  witness% EdenMoment.prices 4412 Zone551.valid4 Bundle0551.v4
private theorem check4412 : test 4412 Bundle0551.v4 (EdenMoment.prices 4412) pk4412.result = true := by decide +kernel
theorem ok4412 : Done EdenMoment.prices 4412 := ⟨Bundle0551.v4,pk4412,check4412⟩

private noncomputable def pk4413 : Packet EdenMoment.prices 4413 Bundle0551.v5 :=
  witness% EdenMoment.prices 4413 Zone551.valid5 Bundle0551.v5
private theorem check4413 : test 4413 Bundle0551.v5 (EdenMoment.prices 4413) pk4413.result = true := by decide +kernel
theorem ok4413 : Done EdenMoment.prices 4413 := ⟨Bundle0551.v5,pk4413,check4413⟩

private noncomputable def pk4414 : Packet EdenMoment.prices 4414 Bundle0551.v6 :=
  witness% EdenMoment.prices 4414 Zone551.valid6 Bundle0551.v6
private theorem check4414 : test 4414 Bundle0551.v6 (EdenMoment.prices 4414) pk4414.result = true := by decide +kernel
theorem ok4414 : Done EdenMoment.prices 4414 := ⟨Bundle0551.v6,pk4414,check4414⟩

private noncomputable def pk4415 : Packet EdenMoment.prices 4415 Bundle0551.v7 :=
  witness% EdenMoment.prices 4415 Zone551.valid7 Bundle0551.v7
private theorem check4415 : test 4415 Bundle0551.v7 (EdenMoment.prices 4415) pk4415.result = true := by decide +kernel
theorem ok4415 : Done EdenMoment.prices 4415 := ⟨Bundle0551.v7,pk4415,check4415⟩
theorem ready : Complete prices 4412 4416 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4412) (EdenMoment.single ok4413)) (EdenMoment.merge (EdenMoment.single ok4414) (EdenMoment.single ok4415)))
end TiltSeg1103
#print axioms TiltSeg1103.ready
