import TiltDB
import TiltImport
import Zone0190
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0381

private noncomputable def pk1524 : Packet EdenMoment.prices 1524 Bundle0190.v4 :=
  witness% EdenMoment.prices 1524 Zone190.valid4 Bundle0190.v4
private theorem check1524 : test 1524 Bundle0190.v4 (EdenMoment.prices 1524) pk1524.result = true := by decide +kernel
theorem ok1524 : Done EdenMoment.prices 1524 := ⟨Bundle0190.v4,pk1524,check1524⟩

private noncomputable def pk1525 : Packet EdenMoment.prices 1525 Bundle0190.v5 :=
  witness% EdenMoment.prices 1525 Zone190.valid5 Bundle0190.v5
private theorem check1525 : test 1525 Bundle0190.v5 (EdenMoment.prices 1525) pk1525.result = true := by decide +kernel
theorem ok1525 : Done EdenMoment.prices 1525 := ⟨Bundle0190.v5,pk1525,check1525⟩

private noncomputable def pk1526 : Packet EdenMoment.prices 1526 Bundle0190.v6 :=
  witness% EdenMoment.prices 1526 Zone190.valid6 Bundle0190.v6
private theorem check1526 : test 1526 Bundle0190.v6 (EdenMoment.prices 1526) pk1526.result = true := by decide +kernel
theorem ok1526 : Done EdenMoment.prices 1526 := ⟨Bundle0190.v6,pk1526,check1526⟩

private noncomputable def pk1527 : Packet EdenMoment.prices 1527 Bundle0190.v7 :=
  witness% EdenMoment.prices 1527 Zone190.valid7 Bundle0190.v7
private theorem check1527 : test 1527 Bundle0190.v7 (EdenMoment.prices 1527) pk1527.result = true := by decide +kernel
theorem ok1527 : Done EdenMoment.prices 1527 := ⟨Bundle0190.v7,pk1527,check1527⟩
theorem ready : Complete prices 1524 1528 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1524) (EdenMoment.single ok1525)) (EdenMoment.merge (EdenMoment.single ok1526) (EdenMoment.single ok1527)))
end TiltSeg0381
#print axioms TiltSeg0381.ready
