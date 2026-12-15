import TiltDB
import TiltImport
import Zone0203
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0406

private noncomputable def pk1624 : Packet EdenMoment.prices 1624 Bundle0203.v0 :=
  witness% EdenMoment.prices 1624 Zone203.valid0 Bundle0203.v0
private theorem check1624 : test 1624 Bundle0203.v0 (EdenMoment.prices 1624) pk1624.result = true := by decide +kernel
theorem ok1624 : Done EdenMoment.prices 1624 := ⟨Bundle0203.v0,pk1624,check1624⟩

private noncomputable def pk1625 : Packet EdenMoment.prices 1625 Bundle0203.v1 :=
  witness% EdenMoment.prices 1625 Zone203.valid1 Bundle0203.v1
private theorem check1625 : test 1625 Bundle0203.v1 (EdenMoment.prices 1625) pk1625.result = true := by decide +kernel
theorem ok1625 : Done EdenMoment.prices 1625 := ⟨Bundle0203.v1,pk1625,check1625⟩

private noncomputable def pk1626 : Packet EdenMoment.prices 1626 Bundle0203.v2 :=
  witness% EdenMoment.prices 1626 Zone203.valid2 Bundle0203.v2
private theorem check1626 : test 1626 Bundle0203.v2 (EdenMoment.prices 1626) pk1626.result = true := by decide +kernel
theorem ok1626 : Done EdenMoment.prices 1626 := ⟨Bundle0203.v2,pk1626,check1626⟩

private noncomputable def pk1627 : Packet EdenMoment.prices 1627 Bundle0203.v3 :=
  witness% EdenMoment.prices 1627 Zone203.valid3 Bundle0203.v3
private theorem check1627 : test 1627 Bundle0203.v3 (EdenMoment.prices 1627) pk1627.result = true := by decide +kernel
theorem ok1627 : Done EdenMoment.prices 1627 := ⟨Bundle0203.v3,pk1627,check1627⟩
theorem ready : Complete prices 1624 1628 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1624) (EdenMoment.single ok1625)) (EdenMoment.merge (EdenMoment.single ok1626) (EdenMoment.single ok1627)))
end TiltSeg0406
#print axioms TiltSeg0406.ready
