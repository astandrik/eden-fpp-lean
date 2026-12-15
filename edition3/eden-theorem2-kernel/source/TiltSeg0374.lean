import TiltDB
import TiltImport
import Zone0187
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0374

private noncomputable def pk1496 : Packet EdenMoment.prices 1496 Bundle0187.v0 :=
  witness% EdenMoment.prices 1496 Zone187.valid0 Bundle0187.v0
private theorem check1496 : test 1496 Bundle0187.v0 (EdenMoment.prices 1496) pk1496.result = true := by decide +kernel
theorem ok1496 : Done EdenMoment.prices 1496 := ⟨Bundle0187.v0,pk1496,check1496⟩

private noncomputable def pk1497 : Packet EdenMoment.prices 1497 Bundle0187.v1 :=
  witness% EdenMoment.prices 1497 Zone187.valid1 Bundle0187.v1
private theorem check1497 : test 1497 Bundle0187.v1 (EdenMoment.prices 1497) pk1497.result = true := by decide +kernel
theorem ok1497 : Done EdenMoment.prices 1497 := ⟨Bundle0187.v1,pk1497,check1497⟩

private noncomputable def pk1498 : Packet EdenMoment.prices 1498 Bundle0187.v2 :=
  witness% EdenMoment.prices 1498 Zone187.valid2 Bundle0187.v2
private theorem check1498 : test 1498 Bundle0187.v2 (EdenMoment.prices 1498) pk1498.result = true := by decide +kernel
theorem ok1498 : Done EdenMoment.prices 1498 := ⟨Bundle0187.v2,pk1498,check1498⟩

private noncomputable def pk1499 : Packet EdenMoment.prices 1499 Bundle0187.v3 :=
  witness% EdenMoment.prices 1499 Zone187.valid3 Bundle0187.v3
private theorem check1499 : test 1499 Bundle0187.v3 (EdenMoment.prices 1499) pk1499.result = true := by decide +kernel
theorem ok1499 : Done EdenMoment.prices 1499 := ⟨Bundle0187.v3,pk1499,check1499⟩
theorem ready : Complete prices 1496 1500 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1496) (EdenMoment.single ok1497)) (EdenMoment.merge (EdenMoment.single ok1498) (EdenMoment.single ok1499)))
end TiltSeg0374
#print axioms TiltSeg0374.ready
