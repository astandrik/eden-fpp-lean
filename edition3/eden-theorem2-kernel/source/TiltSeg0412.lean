import TiltDB
import TiltImport
import Zone0206
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0412

private noncomputable def pk1648 : Packet EdenMoment.prices 1648 Bundle0206.v0 :=
  witness% EdenMoment.prices 1648 Zone206.valid0 Bundle0206.v0
private theorem check1648 : test 1648 Bundle0206.v0 (EdenMoment.prices 1648) pk1648.result = true := by decide +kernel
theorem ok1648 : Done EdenMoment.prices 1648 := ⟨Bundle0206.v0,pk1648,check1648⟩

private noncomputable def pk1649 : Packet EdenMoment.prices 1649 Bundle0206.v1 :=
  witness% EdenMoment.prices 1649 Zone206.valid1 Bundle0206.v1
private theorem check1649 : test 1649 Bundle0206.v1 (EdenMoment.prices 1649) pk1649.result = true := by decide +kernel
theorem ok1649 : Done EdenMoment.prices 1649 := ⟨Bundle0206.v1,pk1649,check1649⟩

private noncomputable def pk1650 : Packet EdenMoment.prices 1650 Bundle0206.v2 :=
  witness% EdenMoment.prices 1650 Zone206.valid2 Bundle0206.v2
private theorem check1650 : test 1650 Bundle0206.v2 (EdenMoment.prices 1650) pk1650.result = true := by decide +kernel
theorem ok1650 : Done EdenMoment.prices 1650 := ⟨Bundle0206.v2,pk1650,check1650⟩

private noncomputable def pk1651 : Packet EdenMoment.prices 1651 Bundle0206.v3 :=
  witness% EdenMoment.prices 1651 Zone206.valid3 Bundle0206.v3
private theorem check1651 : test 1651 Bundle0206.v3 (EdenMoment.prices 1651) pk1651.result = true := by decide +kernel
theorem ok1651 : Done EdenMoment.prices 1651 := ⟨Bundle0206.v3,pk1651,check1651⟩
theorem ready : Complete prices 1648 1652 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1648) (EdenMoment.single ok1649)) (EdenMoment.merge (EdenMoment.single ok1650) (EdenMoment.single ok1651)))
end TiltSeg0412
#print axioms TiltSeg0412.ready
