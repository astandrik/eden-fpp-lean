import TiltDB
import TiltImport
import Zone0133
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0266

private noncomputable def pk1064 : Packet EdenMoment.prices 1064 Bundle0133.v0 :=
  witness% EdenMoment.prices 1064 Zone133.valid0 Bundle0133.v0
private theorem check1064 : test 1064 Bundle0133.v0 (EdenMoment.prices 1064) pk1064.result = true := by decide +kernel
theorem ok1064 : Done EdenMoment.prices 1064 := ⟨Bundle0133.v0,pk1064,check1064⟩

private noncomputable def pk1065 : Packet EdenMoment.prices 1065 Bundle0133.v1 :=
  witness% EdenMoment.prices 1065 Zone133.valid1 Bundle0133.v1
private theorem check1065 : test 1065 Bundle0133.v1 (EdenMoment.prices 1065) pk1065.result = true := by decide +kernel
theorem ok1065 : Done EdenMoment.prices 1065 := ⟨Bundle0133.v1,pk1065,check1065⟩

private noncomputable def pk1066 : Packet EdenMoment.prices 1066 Bundle0133.v2 :=
  witness% EdenMoment.prices 1066 Zone133.valid2 Bundle0133.v2
private theorem check1066 : test 1066 Bundle0133.v2 (EdenMoment.prices 1066) pk1066.result = true := by decide +kernel
theorem ok1066 : Done EdenMoment.prices 1066 := ⟨Bundle0133.v2,pk1066,check1066⟩

private noncomputable def pk1067 : Packet EdenMoment.prices 1067 Bundle0133.v3 :=
  witness% EdenMoment.prices 1067 Zone133.valid3 Bundle0133.v3
private theorem check1067 : test 1067 Bundle0133.v3 (EdenMoment.prices 1067) pk1067.result = true := by decide +kernel
theorem ok1067 : Done EdenMoment.prices 1067 := ⟨Bundle0133.v3,pk1067,check1067⟩
theorem ready : Complete prices 1064 1068 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1064) (EdenMoment.single ok1065)) (EdenMoment.merge (EdenMoment.single ok1066) (EdenMoment.single ok1067)))
end TiltSeg0266
#print axioms TiltSeg0266.ready
