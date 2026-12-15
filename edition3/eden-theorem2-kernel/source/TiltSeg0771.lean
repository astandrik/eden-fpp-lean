import TiltDB
import TiltImport
import Zone0385
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0771

private noncomputable def pk3084 : Packet EdenMoment.prices 3084 Bundle0385.v4 :=
  witness% EdenMoment.prices 3084 Zone385.valid4 Bundle0385.v4
private theorem check3084 : test 3084 Bundle0385.v4 (EdenMoment.prices 3084) pk3084.result = true := by decide +kernel
theorem ok3084 : Done EdenMoment.prices 3084 := ⟨Bundle0385.v4,pk3084,check3084⟩

private noncomputable def pk3085 : Packet EdenMoment.prices 3085 Bundle0385.v5 :=
  witness% EdenMoment.prices 3085 Zone385.valid5 Bundle0385.v5
private theorem check3085 : test 3085 Bundle0385.v5 (EdenMoment.prices 3085) pk3085.result = true := by decide +kernel
theorem ok3085 : Done EdenMoment.prices 3085 := ⟨Bundle0385.v5,pk3085,check3085⟩

private noncomputable def pk3086 : Packet EdenMoment.prices 3086 Bundle0385.v6 :=
  witness% EdenMoment.prices 3086 Zone385.valid6 Bundle0385.v6
private theorem check3086 : test 3086 Bundle0385.v6 (EdenMoment.prices 3086) pk3086.result = true := by decide +kernel
theorem ok3086 : Done EdenMoment.prices 3086 := ⟨Bundle0385.v6,pk3086,check3086⟩

private noncomputable def pk3087 : Packet EdenMoment.prices 3087 Bundle0385.v7 :=
  witness% EdenMoment.prices 3087 Zone385.valid7 Bundle0385.v7
private theorem check3087 : test 3087 Bundle0385.v7 (EdenMoment.prices 3087) pk3087.result = true := by decide +kernel
theorem ok3087 : Done EdenMoment.prices 3087 := ⟨Bundle0385.v7,pk3087,check3087⟩
theorem ready : Complete prices 3084 3088 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3084) (EdenMoment.single ok3085)) (EdenMoment.merge (EdenMoment.single ok3086) (EdenMoment.single ok3087)))
end TiltSeg0771
#print axioms TiltSeg0771.ready
