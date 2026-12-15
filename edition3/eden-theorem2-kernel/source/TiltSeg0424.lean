import TiltDB
import TiltImport
import Zone0212
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0424

private noncomputable def pk1696 : Packet EdenMoment.prices 1696 Bundle0212.v0 :=
  witness% EdenMoment.prices 1696 Zone212.valid0 Bundle0212.v0
private theorem check1696 : test 1696 Bundle0212.v0 (EdenMoment.prices 1696) pk1696.result = true := by decide +kernel
theorem ok1696 : Done EdenMoment.prices 1696 := ⟨Bundle0212.v0,pk1696,check1696⟩

private noncomputable def pk1697 : Packet EdenMoment.prices 1697 Bundle0212.v1 :=
  witness% EdenMoment.prices 1697 Zone212.valid1 Bundle0212.v1
private theorem check1697 : test 1697 Bundle0212.v1 (EdenMoment.prices 1697) pk1697.result = true := by decide +kernel
theorem ok1697 : Done EdenMoment.prices 1697 := ⟨Bundle0212.v1,pk1697,check1697⟩

private noncomputable def pk1698 : Packet EdenMoment.prices 1698 Bundle0212.v2 :=
  witness% EdenMoment.prices 1698 Zone212.valid2 Bundle0212.v2
private theorem check1698 : test 1698 Bundle0212.v2 (EdenMoment.prices 1698) pk1698.result = true := by decide +kernel
theorem ok1698 : Done EdenMoment.prices 1698 := ⟨Bundle0212.v2,pk1698,check1698⟩

private noncomputable def pk1699 : Packet EdenMoment.prices 1699 Bundle0212.v3 :=
  witness% EdenMoment.prices 1699 Zone212.valid3 Bundle0212.v3
private theorem check1699 : test 1699 Bundle0212.v3 (EdenMoment.prices 1699) pk1699.result = true := by decide +kernel
theorem ok1699 : Done EdenMoment.prices 1699 := ⟨Bundle0212.v3,pk1699,check1699⟩
theorem ready : Complete prices 1696 1700 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1696) (EdenMoment.single ok1697)) (EdenMoment.merge (EdenMoment.single ok1698) (EdenMoment.single ok1699)))
end TiltSeg0424
#print axioms TiltSeg0424.ready
