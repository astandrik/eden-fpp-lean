import TiltDB
import TiltImport
import Zone0044
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0089

private noncomputable def pk356 : Packet EdenMoment.prices 356 Bundle0044.v4 :=
  witness% EdenMoment.prices 356 Zone44.valid4 Bundle0044.v4
private theorem check356 : test 356 Bundle0044.v4 (EdenMoment.prices 356) pk356.result = true := by decide +kernel
theorem ok356 : Done EdenMoment.prices 356 := ⟨Bundle0044.v4,pk356,check356⟩

private noncomputable def pk357 : Packet EdenMoment.prices 357 Bundle0044.v5 :=
  witness% EdenMoment.prices 357 Zone44.valid5 Bundle0044.v5
private theorem check357 : test 357 Bundle0044.v5 (EdenMoment.prices 357) pk357.result = true := by decide +kernel
theorem ok357 : Done EdenMoment.prices 357 := ⟨Bundle0044.v5,pk357,check357⟩

private noncomputable def pk358 : Packet EdenMoment.prices 358 Bundle0044.v6 :=
  witness% EdenMoment.prices 358 Zone44.valid6 Bundle0044.v6
private theorem check358 : test 358 Bundle0044.v6 (EdenMoment.prices 358) pk358.result = true := by decide +kernel
theorem ok358 : Done EdenMoment.prices 358 := ⟨Bundle0044.v6,pk358,check358⟩

private noncomputable def pk359 : Packet EdenMoment.prices 359 Bundle0044.v7 :=
  witness% EdenMoment.prices 359 Zone44.valid7 Bundle0044.v7
private theorem check359 : test 359 Bundle0044.v7 (EdenMoment.prices 359) pk359.result = true := by decide +kernel
theorem ok359 : Done EdenMoment.prices 359 := ⟨Bundle0044.v7,pk359,check359⟩
theorem ready : Complete prices 356 360 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok356) (EdenMoment.single ok357)) (EdenMoment.merge (EdenMoment.single ok358) (EdenMoment.single ok359)))
end TiltSeg0089
#print axioms TiltSeg0089.ready
