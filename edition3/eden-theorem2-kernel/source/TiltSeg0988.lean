import TiltDB
import TiltImport
import Zone0494
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0988

private noncomputable def pk3952 : Packet EdenMoment.prices 3952 Bundle0494.v0 :=
  witness% EdenMoment.prices 3952 Zone494.valid0 Bundle0494.v0
private theorem check3952 : test 3952 Bundle0494.v0 (EdenMoment.prices 3952) pk3952.result = true := by decide +kernel
theorem ok3952 : Done EdenMoment.prices 3952 := ⟨Bundle0494.v0,pk3952,check3952⟩

private noncomputable def pk3953 : Packet EdenMoment.prices 3953 Bundle0494.v1 :=
  witness% EdenMoment.prices 3953 Zone494.valid1 Bundle0494.v1
private theorem check3953 : test 3953 Bundle0494.v1 (EdenMoment.prices 3953) pk3953.result = true := by decide +kernel
theorem ok3953 : Done EdenMoment.prices 3953 := ⟨Bundle0494.v1,pk3953,check3953⟩

private noncomputable def pk3954 : Packet EdenMoment.prices 3954 Bundle0494.v2 :=
  witness% EdenMoment.prices 3954 Zone494.valid2 Bundle0494.v2
private theorem check3954 : test 3954 Bundle0494.v2 (EdenMoment.prices 3954) pk3954.result = true := by decide +kernel
theorem ok3954 : Done EdenMoment.prices 3954 := ⟨Bundle0494.v2,pk3954,check3954⟩

private noncomputable def pk3955 : Packet EdenMoment.prices 3955 Bundle0494.v3 :=
  witness% EdenMoment.prices 3955 Zone494.valid3 Bundle0494.v3
private theorem check3955 : test 3955 Bundle0494.v3 (EdenMoment.prices 3955) pk3955.result = true := by decide +kernel
theorem ok3955 : Done EdenMoment.prices 3955 := ⟨Bundle0494.v3,pk3955,check3955⟩
theorem ready : Complete prices 3952 3956 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3952) (EdenMoment.single ok3953)) (EdenMoment.merge (EdenMoment.single ok3954) (EdenMoment.single ok3955)))
end TiltSeg0988
#print axioms TiltSeg0988.ready
