import TiltDB
import TiltImport
import Zone0668
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1337

private noncomputable def pk5348 : Packet EdenMoment.prices 5348 Bundle0668.v4 :=
  witness% EdenMoment.prices 5348 Zone668.valid4 Bundle0668.v4
private theorem check5348 : test 5348 Bundle0668.v4 (EdenMoment.prices 5348) pk5348.result = true := by decide +kernel
theorem ok5348 : Done EdenMoment.prices 5348 := ⟨Bundle0668.v4,pk5348,check5348⟩

private noncomputable def pk5349 : Packet EdenMoment.prices 5349 Bundle0668.v5 :=
  witness% EdenMoment.prices 5349 Zone668.valid5 Bundle0668.v5
private theorem check5349 : test 5349 Bundle0668.v5 (EdenMoment.prices 5349) pk5349.result = true := by decide +kernel
theorem ok5349 : Done EdenMoment.prices 5349 := ⟨Bundle0668.v5,pk5349,check5349⟩

private noncomputable def pk5350 : Packet EdenMoment.prices 5350 Bundle0668.v6 :=
  witness% EdenMoment.prices 5350 Zone668.valid6 Bundle0668.v6
private theorem check5350 : test 5350 Bundle0668.v6 (EdenMoment.prices 5350) pk5350.result = true := by decide +kernel
theorem ok5350 : Done EdenMoment.prices 5350 := ⟨Bundle0668.v6,pk5350,check5350⟩

private noncomputable def pk5351 : Packet EdenMoment.prices 5351 Bundle0668.v7 :=
  witness% EdenMoment.prices 5351 Zone668.valid7 Bundle0668.v7
private theorem check5351 : test 5351 Bundle0668.v7 (EdenMoment.prices 5351) pk5351.result = true := by decide +kernel
theorem ok5351 : Done EdenMoment.prices 5351 := ⟨Bundle0668.v7,pk5351,check5351⟩
theorem ready : Complete prices 5348 5352 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5348) (EdenMoment.single ok5349)) (EdenMoment.merge (EdenMoment.single ok5350) (EdenMoment.single ok5351)))
end TiltSeg1337
#print axioms TiltSeg1337.ready
