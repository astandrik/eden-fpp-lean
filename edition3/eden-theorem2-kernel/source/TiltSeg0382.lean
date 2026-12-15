import TiltDB
import TiltImport
import Zone0191
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0382

private noncomputable def pk1528 : Packet EdenMoment.prices 1528 Bundle0191.v0 :=
  witness% EdenMoment.prices 1528 Zone191.valid0 Bundle0191.v0
private theorem check1528 : test 1528 Bundle0191.v0 (EdenMoment.prices 1528) pk1528.result = true := by decide +kernel
theorem ok1528 : Done EdenMoment.prices 1528 := ⟨Bundle0191.v0,pk1528,check1528⟩

private noncomputable def pk1529 : Packet EdenMoment.prices 1529 Bundle0191.v1 :=
  witness% EdenMoment.prices 1529 Zone191.valid1 Bundle0191.v1
private theorem check1529 : test 1529 Bundle0191.v1 (EdenMoment.prices 1529) pk1529.result = true := by decide +kernel
theorem ok1529 : Done EdenMoment.prices 1529 := ⟨Bundle0191.v1,pk1529,check1529⟩

private noncomputable def pk1530 : Packet EdenMoment.prices 1530 Bundle0191.v2 :=
  witness% EdenMoment.prices 1530 Zone191.valid2 Bundle0191.v2
private theorem check1530 : test 1530 Bundle0191.v2 (EdenMoment.prices 1530) pk1530.result = true := by decide +kernel
theorem ok1530 : Done EdenMoment.prices 1530 := ⟨Bundle0191.v2,pk1530,check1530⟩

private noncomputable def pk1531 : Packet EdenMoment.prices 1531 Bundle0191.v3 :=
  witness% EdenMoment.prices 1531 Zone191.valid3 Bundle0191.v3
private theorem check1531 : test 1531 Bundle0191.v3 (EdenMoment.prices 1531) pk1531.result = true := by decide +kernel
theorem ok1531 : Done EdenMoment.prices 1531 := ⟨Bundle0191.v3,pk1531,check1531⟩
theorem ready : Complete prices 1528 1532 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1528) (EdenMoment.single ok1529)) (EdenMoment.merge (EdenMoment.single ok1530) (EdenMoment.single ok1531)))
end TiltSeg0382
#print axioms TiltSeg0382.ready
