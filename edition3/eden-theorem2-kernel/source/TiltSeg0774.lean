import TiltDB
import TiltImport
import Zone0387
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0774

private noncomputable def pk3096 : Packet EdenMoment.prices 3096 Bundle0387.v0 :=
  witness% EdenMoment.prices 3096 Zone387.valid0 Bundle0387.v0
private theorem check3096 : test 3096 Bundle0387.v0 (EdenMoment.prices 3096) pk3096.result = true := by decide +kernel
theorem ok3096 : Done EdenMoment.prices 3096 := ⟨Bundle0387.v0,pk3096,check3096⟩

private noncomputable def pk3097 : Packet EdenMoment.prices 3097 Bundle0387.v1 :=
  witness% EdenMoment.prices 3097 Zone387.valid1 Bundle0387.v1
private theorem check3097 : test 3097 Bundle0387.v1 (EdenMoment.prices 3097) pk3097.result = true := by decide +kernel
theorem ok3097 : Done EdenMoment.prices 3097 := ⟨Bundle0387.v1,pk3097,check3097⟩

private noncomputable def pk3098 : Packet EdenMoment.prices 3098 Bundle0387.v2 :=
  witness% EdenMoment.prices 3098 Zone387.valid2 Bundle0387.v2
private theorem check3098 : test 3098 Bundle0387.v2 (EdenMoment.prices 3098) pk3098.result = true := by decide +kernel
theorem ok3098 : Done EdenMoment.prices 3098 := ⟨Bundle0387.v2,pk3098,check3098⟩

private noncomputable def pk3099 : Packet EdenMoment.prices 3099 Bundle0387.v3 :=
  witness% EdenMoment.prices 3099 Zone387.valid3 Bundle0387.v3
private theorem check3099 : test 3099 Bundle0387.v3 (EdenMoment.prices 3099) pk3099.result = true := by decide +kernel
theorem ok3099 : Done EdenMoment.prices 3099 := ⟨Bundle0387.v3,pk3099,check3099⟩
theorem ready : Complete prices 3096 3100 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3096) (EdenMoment.single ok3097)) (EdenMoment.merge (EdenMoment.single ok3098) (EdenMoment.single ok3099)))
end TiltSeg0774
#print axioms TiltSeg0774.ready
