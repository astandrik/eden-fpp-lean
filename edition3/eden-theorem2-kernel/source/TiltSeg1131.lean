import TiltDB
import TiltImport
import Zone0565
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1131

private noncomputable def pk4524 : Packet EdenMoment.prices 4524 Bundle0565.v4 :=
  witness% EdenMoment.prices 4524 Zone565.valid4 Bundle0565.v4
private theorem check4524 : test 4524 Bundle0565.v4 (EdenMoment.prices 4524) pk4524.result = true := by decide +kernel
theorem ok4524 : Done EdenMoment.prices 4524 := ⟨Bundle0565.v4,pk4524,check4524⟩

private noncomputable def pk4525 : Packet EdenMoment.prices 4525 Bundle0565.v5 :=
  witness% EdenMoment.prices 4525 Zone565.valid5 Bundle0565.v5
private theorem check4525 : test 4525 Bundle0565.v5 (EdenMoment.prices 4525) pk4525.result = true := by decide +kernel
theorem ok4525 : Done EdenMoment.prices 4525 := ⟨Bundle0565.v5,pk4525,check4525⟩

private noncomputable def pk4526 : Packet EdenMoment.prices 4526 Bundle0565.v6 :=
  witness% EdenMoment.prices 4526 Zone565.valid6 Bundle0565.v6
private theorem check4526 : test 4526 Bundle0565.v6 (EdenMoment.prices 4526) pk4526.result = true := by decide +kernel
theorem ok4526 : Done EdenMoment.prices 4526 := ⟨Bundle0565.v6,pk4526,check4526⟩

private noncomputable def pk4527 : Packet EdenMoment.prices 4527 Bundle0565.v7 :=
  witness% EdenMoment.prices 4527 Zone565.valid7 Bundle0565.v7
private theorem check4527 : test 4527 Bundle0565.v7 (EdenMoment.prices 4527) pk4527.result = true := by decide +kernel
theorem ok4527 : Done EdenMoment.prices 4527 := ⟨Bundle0565.v7,pk4527,check4527⟩
theorem ready : Complete prices 4524 4528 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4524) (EdenMoment.single ok4525)) (EdenMoment.merge (EdenMoment.single ok4526) (EdenMoment.single ok4527)))
end TiltSeg1131
#print axioms TiltSeg1131.ready
