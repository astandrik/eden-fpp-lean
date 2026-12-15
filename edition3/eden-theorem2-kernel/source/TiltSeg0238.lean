import TiltDB
import TiltImport
import Zone0119
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0238

private noncomputable def pk952 : Packet EdenMoment.prices 952 Bundle0119.v0 :=
  witness% EdenMoment.prices 952 Zone119.valid0 Bundle0119.v0
private theorem check952 : test 952 Bundle0119.v0 (EdenMoment.prices 952) pk952.result = true := by decide +kernel
theorem ok952 : Done EdenMoment.prices 952 := ⟨Bundle0119.v0,pk952,check952⟩

private noncomputable def pk953 : Packet EdenMoment.prices 953 Bundle0119.v1 :=
  witness% EdenMoment.prices 953 Zone119.valid1 Bundle0119.v1
private theorem check953 : test 953 Bundle0119.v1 (EdenMoment.prices 953) pk953.result = true := by decide +kernel
theorem ok953 : Done EdenMoment.prices 953 := ⟨Bundle0119.v1,pk953,check953⟩

private noncomputable def pk954 : Packet EdenMoment.prices 954 Bundle0119.v2 :=
  witness% EdenMoment.prices 954 Zone119.valid2 Bundle0119.v2
private theorem check954 : test 954 Bundle0119.v2 (EdenMoment.prices 954) pk954.result = true := by decide +kernel
theorem ok954 : Done EdenMoment.prices 954 := ⟨Bundle0119.v2,pk954,check954⟩

private noncomputable def pk955 : Packet EdenMoment.prices 955 Bundle0119.v3 :=
  witness% EdenMoment.prices 955 Zone119.valid3 Bundle0119.v3
private theorem check955 : test 955 Bundle0119.v3 (EdenMoment.prices 955) pk955.result = true := by decide +kernel
theorem ok955 : Done EdenMoment.prices 955 := ⟨Bundle0119.v3,pk955,check955⟩
theorem ready : Complete prices 952 956 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok952) (EdenMoment.single ok953)) (EdenMoment.merge (EdenMoment.single ok954) (EdenMoment.single ok955)))
end TiltSeg0238
#print axioms TiltSeg0238.ready
