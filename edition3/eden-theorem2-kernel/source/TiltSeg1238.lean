import TiltDB
import TiltImport
import Zone0619
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1238

private noncomputable def pk4952 : Packet EdenMoment.prices 4952 Bundle0619.v0 :=
  witness% EdenMoment.prices 4952 Zone619.valid0 Bundle0619.v0
private theorem check4952 : test 4952 Bundle0619.v0 (EdenMoment.prices 4952) pk4952.result = true := by decide +kernel
theorem ok4952 : Done EdenMoment.prices 4952 := ⟨Bundle0619.v0,pk4952,check4952⟩

private noncomputable def pk4953 : Packet EdenMoment.prices 4953 Bundle0619.v1 :=
  witness% EdenMoment.prices 4953 Zone619.valid1 Bundle0619.v1
private theorem check4953 : test 4953 Bundle0619.v1 (EdenMoment.prices 4953) pk4953.result = true := by decide +kernel
theorem ok4953 : Done EdenMoment.prices 4953 := ⟨Bundle0619.v1,pk4953,check4953⟩

private noncomputable def pk4954 : Packet EdenMoment.prices 4954 Bundle0619.v2 :=
  witness% EdenMoment.prices 4954 Zone619.valid2 Bundle0619.v2
private theorem check4954 : test 4954 Bundle0619.v2 (EdenMoment.prices 4954) pk4954.result = true := by decide +kernel
theorem ok4954 : Done EdenMoment.prices 4954 := ⟨Bundle0619.v2,pk4954,check4954⟩

private noncomputable def pk4955 : Packet EdenMoment.prices 4955 Bundle0619.v3 :=
  witness% EdenMoment.prices 4955 Zone619.valid3 Bundle0619.v3
private theorem check4955 : test 4955 Bundle0619.v3 (EdenMoment.prices 4955) pk4955.result = true := by decide +kernel
theorem ok4955 : Done EdenMoment.prices 4955 := ⟨Bundle0619.v3,pk4955,check4955⟩
theorem ready : Complete prices 4952 4956 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4952) (EdenMoment.single ok4953)) (EdenMoment.merge (EdenMoment.single ok4954) (EdenMoment.single ok4955)))
end TiltSeg1238
#print axioms TiltSeg1238.ready
