import TiltDB
import TiltImport
import Zone0815
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1631

private noncomputable def pk6524 : Packet EdenMoment.prices 6524 Bundle0815.v4 :=
  witness% EdenMoment.prices 6524 Zone815.valid4 Bundle0815.v4
private theorem check6524 : test 6524 Bundle0815.v4 (EdenMoment.prices 6524) pk6524.result = true := by decide +kernel
theorem ok6524 : Done EdenMoment.prices 6524 := ⟨Bundle0815.v4,pk6524,check6524⟩

private noncomputable def pk6525 : Packet EdenMoment.prices 6525 Bundle0815.v5 :=
  witness% EdenMoment.prices 6525 Zone815.valid5 Bundle0815.v5
private theorem check6525 : test 6525 Bundle0815.v5 (EdenMoment.prices 6525) pk6525.result = true := by decide +kernel
theorem ok6525 : Done EdenMoment.prices 6525 := ⟨Bundle0815.v5,pk6525,check6525⟩

private noncomputable def pk6526 : Packet EdenMoment.prices 6526 Bundle0815.v6 :=
  witness% EdenMoment.prices 6526 Zone815.valid6 Bundle0815.v6
private theorem check6526 : test 6526 Bundle0815.v6 (EdenMoment.prices 6526) pk6526.result = true := by decide +kernel
theorem ok6526 : Done EdenMoment.prices 6526 := ⟨Bundle0815.v6,pk6526,check6526⟩

private noncomputable def pk6527 : Packet EdenMoment.prices 6527 Bundle0815.v7 :=
  witness% EdenMoment.prices 6527 Zone815.valid7 Bundle0815.v7
private theorem check6527 : test 6527 Bundle0815.v7 (EdenMoment.prices 6527) pk6527.result = true := by decide +kernel
theorem ok6527 : Done EdenMoment.prices 6527 := ⟨Bundle0815.v7,pk6527,check6527⟩
theorem ready : Complete prices 6524 6528 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6524) (EdenMoment.single ok6525)) (EdenMoment.merge (EdenMoment.single ok6526) (EdenMoment.single ok6527)))
end TiltSeg1631
#print axioms TiltSeg1631.ready
