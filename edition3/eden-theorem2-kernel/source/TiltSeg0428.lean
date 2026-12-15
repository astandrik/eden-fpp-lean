import TiltDB
import TiltImport
import Zone0214
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0428

private noncomputable def pk1712 : Packet EdenMoment.prices 1712 Bundle0214.v0 :=
  witness% EdenMoment.prices 1712 Zone214.valid0 Bundle0214.v0
private theorem check1712 : test 1712 Bundle0214.v0 (EdenMoment.prices 1712) pk1712.result = true := by decide +kernel
theorem ok1712 : Done EdenMoment.prices 1712 := ⟨Bundle0214.v0,pk1712,check1712⟩

private noncomputable def pk1713 : Packet EdenMoment.prices 1713 Bundle0214.v1 :=
  witness% EdenMoment.prices 1713 Zone214.valid1 Bundle0214.v1
private theorem check1713 : test 1713 Bundle0214.v1 (EdenMoment.prices 1713) pk1713.result = true := by decide +kernel
theorem ok1713 : Done EdenMoment.prices 1713 := ⟨Bundle0214.v1,pk1713,check1713⟩

private noncomputable def pk1714 : Packet EdenMoment.prices 1714 Bundle0214.v2 :=
  witness% EdenMoment.prices 1714 Zone214.valid2 Bundle0214.v2
private theorem check1714 : test 1714 Bundle0214.v2 (EdenMoment.prices 1714) pk1714.result = true := by decide +kernel
theorem ok1714 : Done EdenMoment.prices 1714 := ⟨Bundle0214.v2,pk1714,check1714⟩

private noncomputable def pk1715 : Packet EdenMoment.prices 1715 Bundle0214.v3 :=
  witness% EdenMoment.prices 1715 Zone214.valid3 Bundle0214.v3
private theorem check1715 : test 1715 Bundle0214.v3 (EdenMoment.prices 1715) pk1715.result = true := by decide +kernel
theorem ok1715 : Done EdenMoment.prices 1715 := ⟨Bundle0214.v3,pk1715,check1715⟩
theorem ready : Complete prices 1712 1716 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1712) (EdenMoment.single ok1713)) (EdenMoment.merge (EdenMoment.single ok1714) (EdenMoment.single ok1715)))
end TiltSeg0428
#print axioms TiltSeg0428.ready
