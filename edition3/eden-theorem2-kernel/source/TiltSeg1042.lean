import TiltDB
import TiltImport
import Zone0521
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1042

private noncomputable def pk4168 : Packet EdenMoment.prices 4168 Bundle0521.v0 :=
  witness% EdenMoment.prices 4168 Zone521.valid0 Bundle0521.v0
private theorem check4168 : test 4168 Bundle0521.v0 (EdenMoment.prices 4168) pk4168.result = true := by decide +kernel
theorem ok4168 : Done EdenMoment.prices 4168 := ⟨Bundle0521.v0,pk4168,check4168⟩

private noncomputable def pk4169 : Packet EdenMoment.prices 4169 Bundle0521.v1 :=
  witness% EdenMoment.prices 4169 Zone521.valid1 Bundle0521.v1
private theorem check4169 : test 4169 Bundle0521.v1 (EdenMoment.prices 4169) pk4169.result = true := by decide +kernel
theorem ok4169 : Done EdenMoment.prices 4169 := ⟨Bundle0521.v1,pk4169,check4169⟩

private noncomputable def pk4170 : Packet EdenMoment.prices 4170 Bundle0521.v2 :=
  witness% EdenMoment.prices 4170 Zone521.valid2 Bundle0521.v2
private theorem check4170 : test 4170 Bundle0521.v2 (EdenMoment.prices 4170) pk4170.result = true := by decide +kernel
theorem ok4170 : Done EdenMoment.prices 4170 := ⟨Bundle0521.v2,pk4170,check4170⟩

private noncomputable def pk4171 : Packet EdenMoment.prices 4171 Bundle0521.v3 :=
  witness% EdenMoment.prices 4171 Zone521.valid3 Bundle0521.v3
private theorem check4171 : test 4171 Bundle0521.v3 (EdenMoment.prices 4171) pk4171.result = true := by decide +kernel
theorem ok4171 : Done EdenMoment.prices 4171 := ⟨Bundle0521.v3,pk4171,check4171⟩
theorem ready : Complete prices 4168 4172 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4168) (EdenMoment.single ok4169)) (EdenMoment.merge (EdenMoment.single ok4170) (EdenMoment.single ok4171)))
end TiltSeg1042
#print axioms TiltSeg1042.ready
