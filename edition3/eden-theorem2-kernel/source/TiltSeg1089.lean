import TiltDB
import TiltImport
import Zone0544
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1089

private noncomputable def pk4356 : Packet EdenMoment.prices 4356 Bundle0544.v4 :=
  witness% EdenMoment.prices 4356 Zone544.valid4 Bundle0544.v4
private theorem check4356 : test 4356 Bundle0544.v4 (EdenMoment.prices 4356) pk4356.result = true := by decide +kernel
theorem ok4356 : Done EdenMoment.prices 4356 := ⟨Bundle0544.v4,pk4356,check4356⟩

private noncomputable def pk4357 : Packet EdenMoment.prices 4357 Bundle0544.v5 :=
  witness% EdenMoment.prices 4357 Zone544.valid5 Bundle0544.v5
private theorem check4357 : test 4357 Bundle0544.v5 (EdenMoment.prices 4357) pk4357.result = true := by decide +kernel
theorem ok4357 : Done EdenMoment.prices 4357 := ⟨Bundle0544.v5,pk4357,check4357⟩

private noncomputable def pk4358 : Packet EdenMoment.prices 4358 Bundle0544.v6 :=
  witness% EdenMoment.prices 4358 Zone544.valid6 Bundle0544.v6
private theorem check4358 : test 4358 Bundle0544.v6 (EdenMoment.prices 4358) pk4358.result = true := by decide +kernel
theorem ok4358 : Done EdenMoment.prices 4358 := ⟨Bundle0544.v6,pk4358,check4358⟩

private noncomputable def pk4359 : Packet EdenMoment.prices 4359 Bundle0544.v7 :=
  witness% EdenMoment.prices 4359 Zone544.valid7 Bundle0544.v7
private theorem check4359 : test 4359 Bundle0544.v7 (EdenMoment.prices 4359) pk4359.result = true := by decide +kernel
theorem ok4359 : Done EdenMoment.prices 4359 := ⟨Bundle0544.v7,pk4359,check4359⟩
theorem ready : Complete prices 4356 4360 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4356) (EdenMoment.single ok4357)) (EdenMoment.merge (EdenMoment.single ok4358) (EdenMoment.single ok4359)))
end TiltSeg1089
#print axioms TiltSeg1089.ready
