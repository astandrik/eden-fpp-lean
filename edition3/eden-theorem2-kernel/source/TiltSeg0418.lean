import TiltDB
import TiltImport
import Zone0209
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0418

private noncomputable def pk1672 : Packet EdenMoment.prices 1672 Bundle0209.v0 :=
  witness% EdenMoment.prices 1672 Zone209.valid0 Bundle0209.v0
private theorem check1672 : test 1672 Bundle0209.v0 (EdenMoment.prices 1672) pk1672.result = true := by decide +kernel
theorem ok1672 : Done EdenMoment.prices 1672 := ⟨Bundle0209.v0,pk1672,check1672⟩

private noncomputable def pk1673 : Packet EdenMoment.prices 1673 Bundle0209.v1 :=
  witness% EdenMoment.prices 1673 Zone209.valid1 Bundle0209.v1
private theorem check1673 : test 1673 Bundle0209.v1 (EdenMoment.prices 1673) pk1673.result = true := by decide +kernel
theorem ok1673 : Done EdenMoment.prices 1673 := ⟨Bundle0209.v1,pk1673,check1673⟩

private noncomputable def pk1674 : Packet EdenMoment.prices 1674 Bundle0209.v2 :=
  witness% EdenMoment.prices 1674 Zone209.valid2 Bundle0209.v2
private theorem check1674 : test 1674 Bundle0209.v2 (EdenMoment.prices 1674) pk1674.result = true := by decide +kernel
theorem ok1674 : Done EdenMoment.prices 1674 := ⟨Bundle0209.v2,pk1674,check1674⟩

private noncomputable def pk1675 : Packet EdenMoment.prices 1675 Bundle0209.v3 :=
  witness% EdenMoment.prices 1675 Zone209.valid3 Bundle0209.v3
private theorem check1675 : test 1675 Bundle0209.v3 (EdenMoment.prices 1675) pk1675.result = true := by decide +kernel
theorem ok1675 : Done EdenMoment.prices 1675 := ⟨Bundle0209.v3,pk1675,check1675⟩
theorem ready : Complete prices 1672 1676 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1672) (EdenMoment.single ok1673)) (EdenMoment.merge (EdenMoment.single ok1674) (EdenMoment.single ok1675)))
end TiltSeg0418
#print axioms TiltSeg0418.ready
