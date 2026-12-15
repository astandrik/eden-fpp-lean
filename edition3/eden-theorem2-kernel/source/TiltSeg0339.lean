import TiltDB
import TiltImport
import Zone0169
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0339

private noncomputable def pk1356 : Packet EdenMoment.prices 1356 Bundle0169.v4 :=
  witness% EdenMoment.prices 1356 Zone169.valid4 Bundle0169.v4
private theorem check1356 : test 1356 Bundle0169.v4 (EdenMoment.prices 1356) pk1356.result = true := by decide +kernel
theorem ok1356 : Done EdenMoment.prices 1356 := ⟨Bundle0169.v4,pk1356,check1356⟩

private noncomputable def pk1357 : Packet EdenMoment.prices 1357 Bundle0169.v5 :=
  witness% EdenMoment.prices 1357 Zone169.valid5 Bundle0169.v5
private theorem check1357 : test 1357 Bundle0169.v5 (EdenMoment.prices 1357) pk1357.result = true := by decide +kernel
theorem ok1357 : Done EdenMoment.prices 1357 := ⟨Bundle0169.v5,pk1357,check1357⟩

private noncomputable def pk1358 : Packet EdenMoment.prices 1358 Bundle0169.v6 :=
  witness% EdenMoment.prices 1358 Zone169.valid6 Bundle0169.v6
private theorem check1358 : test 1358 Bundle0169.v6 (EdenMoment.prices 1358) pk1358.result = true := by decide +kernel
theorem ok1358 : Done EdenMoment.prices 1358 := ⟨Bundle0169.v6,pk1358,check1358⟩

private noncomputable def pk1359 : Packet EdenMoment.prices 1359 Bundle0169.v7 :=
  witness% EdenMoment.prices 1359 Zone169.valid7 Bundle0169.v7
private theorem check1359 : test 1359 Bundle0169.v7 (EdenMoment.prices 1359) pk1359.result = true := by decide +kernel
theorem ok1359 : Done EdenMoment.prices 1359 := ⟨Bundle0169.v7,pk1359,check1359⟩
theorem ready : Complete prices 1356 1360 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1356) (EdenMoment.single ok1357)) (EdenMoment.merge (EdenMoment.single ok1358) (EdenMoment.single ok1359)))
end TiltSeg0339
#print axioms TiltSeg0339.ready
