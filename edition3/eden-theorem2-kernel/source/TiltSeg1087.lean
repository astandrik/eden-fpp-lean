import TiltDB
import TiltImport
import Zone0543
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1087

private noncomputable def pk4348 : Packet EdenMoment.prices 4348 Bundle0543.v4 :=
  witness% EdenMoment.prices 4348 Zone543.valid4 Bundle0543.v4
private theorem check4348 : test 4348 Bundle0543.v4 (EdenMoment.prices 4348) pk4348.result = true := by decide +kernel
theorem ok4348 : Done EdenMoment.prices 4348 := ⟨Bundle0543.v4,pk4348,check4348⟩

private noncomputable def pk4349 : Packet EdenMoment.prices 4349 Bundle0543.v5 :=
  witness% EdenMoment.prices 4349 Zone543.valid5 Bundle0543.v5
private theorem check4349 : test 4349 Bundle0543.v5 (EdenMoment.prices 4349) pk4349.result = true := by decide +kernel
theorem ok4349 : Done EdenMoment.prices 4349 := ⟨Bundle0543.v5,pk4349,check4349⟩

private noncomputable def pk4350 : Packet EdenMoment.prices 4350 Bundle0543.v6 :=
  witness% EdenMoment.prices 4350 Zone543.valid6 Bundle0543.v6
private theorem check4350 : test 4350 Bundle0543.v6 (EdenMoment.prices 4350) pk4350.result = true := by decide +kernel
theorem ok4350 : Done EdenMoment.prices 4350 := ⟨Bundle0543.v6,pk4350,check4350⟩

private noncomputable def pk4351 : Packet EdenMoment.prices 4351 Bundle0543.v7 :=
  witness% EdenMoment.prices 4351 Zone543.valid7 Bundle0543.v7
private theorem check4351 : test 4351 Bundle0543.v7 (EdenMoment.prices 4351) pk4351.result = true := by decide +kernel
theorem ok4351 : Done EdenMoment.prices 4351 := ⟨Bundle0543.v7,pk4351,check4351⟩
theorem ready : Complete prices 4348 4352 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4348) (EdenMoment.single ok4349)) (EdenMoment.merge (EdenMoment.single ok4350) (EdenMoment.single ok4351)))
end TiltSeg1087
#print axioms TiltSeg1087.ready
