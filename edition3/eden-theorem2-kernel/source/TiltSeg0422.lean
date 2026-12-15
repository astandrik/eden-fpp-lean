import TiltDB
import TiltImport
import Zone0211
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0422

private noncomputable def pk1688 : Packet EdenMoment.prices 1688 Bundle0211.v0 :=
  witness% EdenMoment.prices 1688 Zone211.valid0 Bundle0211.v0
private theorem check1688 : test 1688 Bundle0211.v0 (EdenMoment.prices 1688) pk1688.result = true := by decide +kernel
theorem ok1688 : Done EdenMoment.prices 1688 := ⟨Bundle0211.v0,pk1688,check1688⟩

private noncomputable def pk1689 : Packet EdenMoment.prices 1689 Bundle0211.v1 :=
  witness% EdenMoment.prices 1689 Zone211.valid1 Bundle0211.v1
private theorem check1689 : test 1689 Bundle0211.v1 (EdenMoment.prices 1689) pk1689.result = true := by decide +kernel
theorem ok1689 : Done EdenMoment.prices 1689 := ⟨Bundle0211.v1,pk1689,check1689⟩

private noncomputable def pk1690 : Packet EdenMoment.prices 1690 Bundle0211.v2 :=
  witness% EdenMoment.prices 1690 Zone211.valid2 Bundle0211.v2
private theorem check1690 : test 1690 Bundle0211.v2 (EdenMoment.prices 1690) pk1690.result = true := by decide +kernel
theorem ok1690 : Done EdenMoment.prices 1690 := ⟨Bundle0211.v2,pk1690,check1690⟩

private noncomputable def pk1691 : Packet EdenMoment.prices 1691 Bundle0211.v3 :=
  witness% EdenMoment.prices 1691 Zone211.valid3 Bundle0211.v3
private theorem check1691 : test 1691 Bundle0211.v3 (EdenMoment.prices 1691) pk1691.result = true := by decide +kernel
theorem ok1691 : Done EdenMoment.prices 1691 := ⟨Bundle0211.v3,pk1691,check1691⟩
theorem ready : Complete prices 1688 1692 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1688) (EdenMoment.single ok1689)) (EdenMoment.merge (EdenMoment.single ok1690) (EdenMoment.single ok1691)))
end TiltSeg0422
#print axioms TiltSeg0422.ready
