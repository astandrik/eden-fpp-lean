import TiltDB
import TiltImport
import Zone0646
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1292

private noncomputable def pk5168 : Packet EdenMoment.prices 5168 Bundle0646.v0 :=
  witness% EdenMoment.prices 5168 Zone646.valid0 Bundle0646.v0
private theorem check5168 : test 5168 Bundle0646.v0 (EdenMoment.prices 5168) pk5168.result = true := by decide +kernel
theorem ok5168 : Done EdenMoment.prices 5168 := ⟨Bundle0646.v0,pk5168,check5168⟩

private noncomputable def pk5169 : Packet EdenMoment.prices 5169 Bundle0646.v1 :=
  witness% EdenMoment.prices 5169 Zone646.valid1 Bundle0646.v1
private theorem check5169 : test 5169 Bundle0646.v1 (EdenMoment.prices 5169) pk5169.result = true := by decide +kernel
theorem ok5169 : Done EdenMoment.prices 5169 := ⟨Bundle0646.v1,pk5169,check5169⟩

private noncomputable def pk5170 : Packet EdenMoment.prices 5170 Bundle0646.v2 :=
  witness% EdenMoment.prices 5170 Zone646.valid2 Bundle0646.v2
private theorem check5170 : test 5170 Bundle0646.v2 (EdenMoment.prices 5170) pk5170.result = true := by decide +kernel
theorem ok5170 : Done EdenMoment.prices 5170 := ⟨Bundle0646.v2,pk5170,check5170⟩

private noncomputable def pk5171 : Packet EdenMoment.prices 5171 Bundle0646.v3 :=
  witness% EdenMoment.prices 5171 Zone646.valid3 Bundle0646.v3
private theorem check5171 : test 5171 Bundle0646.v3 (EdenMoment.prices 5171) pk5171.result = true := by decide +kernel
theorem ok5171 : Done EdenMoment.prices 5171 := ⟨Bundle0646.v3,pk5171,check5171⟩
theorem ready : Complete prices 5168 5172 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5168) (EdenMoment.single ok5169)) (EdenMoment.merge (EdenMoment.single ok5170) (EdenMoment.single ok5171)))
end TiltSeg1292
#print axioms TiltSeg1292.ready
