import TiltDB
import TiltImport
import Zone0771
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1542

private noncomputable def pk6168 : Packet EdenMoment.prices 6168 Bundle0771.v0 :=
  witness% EdenMoment.prices 6168 Zone771.valid0 Bundle0771.v0
private theorem check6168 : test 6168 Bundle0771.v0 (EdenMoment.prices 6168) pk6168.result = true := by decide +kernel
theorem ok6168 : Done EdenMoment.prices 6168 := ⟨Bundle0771.v0,pk6168,check6168⟩

private noncomputable def pk6169 : Packet EdenMoment.prices 6169 Bundle0771.v1 :=
  witness% EdenMoment.prices 6169 Zone771.valid1 Bundle0771.v1
private theorem check6169 : test 6169 Bundle0771.v1 (EdenMoment.prices 6169) pk6169.result = true := by decide +kernel
theorem ok6169 : Done EdenMoment.prices 6169 := ⟨Bundle0771.v1,pk6169,check6169⟩

private noncomputable def pk6170 : Packet EdenMoment.prices 6170 Bundle0771.v2 :=
  witness% EdenMoment.prices 6170 Zone771.valid2 Bundle0771.v2
private theorem check6170 : test 6170 Bundle0771.v2 (EdenMoment.prices 6170) pk6170.result = true := by decide +kernel
theorem ok6170 : Done EdenMoment.prices 6170 := ⟨Bundle0771.v2,pk6170,check6170⟩

private noncomputable def pk6171 : Packet EdenMoment.prices 6171 Bundle0771.v3 :=
  witness% EdenMoment.prices 6171 Zone771.valid3 Bundle0771.v3
private theorem check6171 : test 6171 Bundle0771.v3 (EdenMoment.prices 6171) pk6171.result = true := by decide +kernel
theorem ok6171 : Done EdenMoment.prices 6171 := ⟨Bundle0771.v3,pk6171,check6171⟩
theorem ready : Complete prices 6168 6172 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6168) (EdenMoment.single ok6169)) (EdenMoment.merge (EdenMoment.single ok6170) (EdenMoment.single ok6171)))
end TiltSeg1542
#print axioms TiltSeg1542.ready
