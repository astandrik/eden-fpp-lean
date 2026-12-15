import TiltDB
import TiltImport
import Zone0185
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0371

private noncomputable def pk1484 : Packet EdenMoment.prices 1484 Bundle0185.v4 :=
  witness% EdenMoment.prices 1484 Zone185.valid4 Bundle0185.v4
private theorem check1484 : test 1484 Bundle0185.v4 (EdenMoment.prices 1484) pk1484.result = true := by decide +kernel
theorem ok1484 : Done EdenMoment.prices 1484 := ⟨Bundle0185.v4,pk1484,check1484⟩

private noncomputable def pk1485 : Packet EdenMoment.prices 1485 Bundle0185.v5 :=
  witness% EdenMoment.prices 1485 Zone185.valid5 Bundle0185.v5
private theorem check1485 : test 1485 Bundle0185.v5 (EdenMoment.prices 1485) pk1485.result = true := by decide +kernel
theorem ok1485 : Done EdenMoment.prices 1485 := ⟨Bundle0185.v5,pk1485,check1485⟩

private noncomputable def pk1486 : Packet EdenMoment.prices 1486 Bundle0185.v6 :=
  witness% EdenMoment.prices 1486 Zone185.valid6 Bundle0185.v6
private theorem check1486 : test 1486 Bundle0185.v6 (EdenMoment.prices 1486) pk1486.result = true := by decide +kernel
theorem ok1486 : Done EdenMoment.prices 1486 := ⟨Bundle0185.v6,pk1486,check1486⟩

private noncomputable def pk1487 : Packet EdenMoment.prices 1487 Bundle0185.v7 :=
  witness% EdenMoment.prices 1487 Zone185.valid7 Bundle0185.v7
private theorem check1487 : test 1487 Bundle0185.v7 (EdenMoment.prices 1487) pk1487.result = true := by decide +kernel
theorem ok1487 : Done EdenMoment.prices 1487 := ⟨Bundle0185.v7,pk1487,check1487⟩
theorem ready : Complete prices 1484 1488 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1484) (EdenMoment.single ok1485)) (EdenMoment.merge (EdenMoment.single ok1486) (EdenMoment.single ok1487)))
end TiltSeg0371
#print axioms TiltSeg0371.ready
