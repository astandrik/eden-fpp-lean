import TiltDB
import TiltImport
import Zone0419
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0839

private noncomputable def pk3356 : Packet EdenMoment.prices 3356 Bundle0419.v4 :=
  witness% EdenMoment.prices 3356 Zone419.valid4 Bundle0419.v4
private theorem check3356 : test 3356 Bundle0419.v4 (EdenMoment.prices 3356) pk3356.result = true := by decide +kernel
theorem ok3356 : Done EdenMoment.prices 3356 := ⟨Bundle0419.v4,pk3356,check3356⟩

private noncomputable def pk3357 : Packet EdenMoment.prices 3357 Bundle0419.v5 :=
  witness% EdenMoment.prices 3357 Zone419.valid5 Bundle0419.v5
private theorem check3357 : test 3357 Bundle0419.v5 (EdenMoment.prices 3357) pk3357.result = true := by decide +kernel
theorem ok3357 : Done EdenMoment.prices 3357 := ⟨Bundle0419.v5,pk3357,check3357⟩

private noncomputable def pk3358 : Packet EdenMoment.prices 3358 Bundle0419.v6 :=
  witness% EdenMoment.prices 3358 Zone419.valid6 Bundle0419.v6
private theorem check3358 : test 3358 Bundle0419.v6 (EdenMoment.prices 3358) pk3358.result = true := by decide +kernel
theorem ok3358 : Done EdenMoment.prices 3358 := ⟨Bundle0419.v6,pk3358,check3358⟩

private noncomputable def pk3359 : Packet EdenMoment.prices 3359 Bundle0419.v7 :=
  witness% EdenMoment.prices 3359 Zone419.valid7 Bundle0419.v7
private theorem check3359 : test 3359 Bundle0419.v7 (EdenMoment.prices 3359) pk3359.result = true := by decide +kernel
theorem ok3359 : Done EdenMoment.prices 3359 := ⟨Bundle0419.v7,pk3359,check3359⟩
theorem ready : Complete prices 3356 3360 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3356) (EdenMoment.single ok3357)) (EdenMoment.merge (EdenMoment.single ok3358) (EdenMoment.single ok3359)))
end TiltSeg0839
#print axioms TiltSeg0839.ready
