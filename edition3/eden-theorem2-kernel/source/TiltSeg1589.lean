import TiltDB
import TiltImport
import Zone0794
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1589

private noncomputable def pk6356 : Packet EdenMoment.prices 6356 Bundle0794.v4 :=
  witness% EdenMoment.prices 6356 Zone794.valid4 Bundle0794.v4
private theorem check6356 : test 6356 Bundle0794.v4 (EdenMoment.prices 6356) pk6356.result = true := by decide +kernel
theorem ok6356 : Done EdenMoment.prices 6356 := ⟨Bundle0794.v4,pk6356,check6356⟩

private noncomputable def pk6357 : Packet EdenMoment.prices 6357 Bundle0794.v5 :=
  witness% EdenMoment.prices 6357 Zone794.valid5 Bundle0794.v5
private theorem check6357 : test 6357 Bundle0794.v5 (EdenMoment.prices 6357) pk6357.result = true := by decide +kernel
theorem ok6357 : Done EdenMoment.prices 6357 := ⟨Bundle0794.v5,pk6357,check6357⟩

private noncomputable def pk6358 : Packet EdenMoment.prices 6358 Bundle0794.v6 :=
  witness% EdenMoment.prices 6358 Zone794.valid6 Bundle0794.v6
private theorem check6358 : test 6358 Bundle0794.v6 (EdenMoment.prices 6358) pk6358.result = true := by decide +kernel
theorem ok6358 : Done EdenMoment.prices 6358 := ⟨Bundle0794.v6,pk6358,check6358⟩

private noncomputable def pk6359 : Packet EdenMoment.prices 6359 Bundle0794.v7 :=
  witness% EdenMoment.prices 6359 Zone794.valid7 Bundle0794.v7
private theorem check6359 : test 6359 Bundle0794.v7 (EdenMoment.prices 6359) pk6359.result = true := by decide +kernel
theorem ok6359 : Done EdenMoment.prices 6359 := ⟨Bundle0794.v7,pk6359,check6359⟩
theorem ready : Complete prices 6356 6360 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6356) (EdenMoment.single ok6357)) (EdenMoment.merge (EdenMoment.single ok6358) (EdenMoment.single ok6359)))
end TiltSeg1589
#print axioms TiltSeg1589.ready
