import TiltDB
import TiltImport
import Zone0168
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0337

private noncomputable def pk1348 : Packet EdenMoment.prices 1348 Bundle0168.v4 :=
  witness% EdenMoment.prices 1348 Zone168.valid4 Bundle0168.v4
private theorem check1348 : test 1348 Bundle0168.v4 (EdenMoment.prices 1348) pk1348.result = true := by decide +kernel
theorem ok1348 : Done EdenMoment.prices 1348 := ⟨Bundle0168.v4,pk1348,check1348⟩

private noncomputable def pk1349 : Packet EdenMoment.prices 1349 Bundle0168.v5 :=
  witness% EdenMoment.prices 1349 Zone168.valid5 Bundle0168.v5
private theorem check1349 : test 1349 Bundle0168.v5 (EdenMoment.prices 1349) pk1349.result = true := by decide +kernel
theorem ok1349 : Done EdenMoment.prices 1349 := ⟨Bundle0168.v5,pk1349,check1349⟩

private noncomputable def pk1350 : Packet EdenMoment.prices 1350 Bundle0168.v6 :=
  witness% EdenMoment.prices 1350 Zone168.valid6 Bundle0168.v6
private theorem check1350 : test 1350 Bundle0168.v6 (EdenMoment.prices 1350) pk1350.result = true := by decide +kernel
theorem ok1350 : Done EdenMoment.prices 1350 := ⟨Bundle0168.v6,pk1350,check1350⟩

private noncomputable def pk1351 : Packet EdenMoment.prices 1351 Bundle0168.v7 :=
  witness% EdenMoment.prices 1351 Zone168.valid7 Bundle0168.v7
private theorem check1351 : test 1351 Bundle0168.v7 (EdenMoment.prices 1351) pk1351.result = true := by decide +kernel
theorem ok1351 : Done EdenMoment.prices 1351 := ⟨Bundle0168.v7,pk1351,check1351⟩
theorem ready : Complete prices 1348 1352 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1348) (EdenMoment.single ok1349)) (EdenMoment.merge (EdenMoment.single ok1350) (EdenMoment.single ok1351)))
end TiltSeg0337
#print axioms TiltSeg0337.ready
