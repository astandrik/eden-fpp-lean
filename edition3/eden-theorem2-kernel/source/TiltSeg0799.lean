import TiltDB
import TiltImport
import Zone0399
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0799

private noncomputable def pk3196 : Packet EdenMoment.prices 3196 Bundle0399.v4 :=
  witness% EdenMoment.prices 3196 Zone399.valid4 Bundle0399.v4
private theorem check3196 : test 3196 Bundle0399.v4 (EdenMoment.prices 3196) pk3196.result = true := by decide +kernel
theorem ok3196 : Done EdenMoment.prices 3196 := ⟨Bundle0399.v4,pk3196,check3196⟩

private noncomputable def pk3197 : Packet EdenMoment.prices 3197 Bundle0399.v5 :=
  witness% EdenMoment.prices 3197 Zone399.valid5 Bundle0399.v5
private theorem check3197 : test 3197 Bundle0399.v5 (EdenMoment.prices 3197) pk3197.result = true := by decide +kernel
theorem ok3197 : Done EdenMoment.prices 3197 := ⟨Bundle0399.v5,pk3197,check3197⟩

private noncomputable def pk3198 : Packet EdenMoment.prices 3198 Bundle0399.v6 :=
  witness% EdenMoment.prices 3198 Zone399.valid6 Bundle0399.v6
private theorem check3198 : test 3198 Bundle0399.v6 (EdenMoment.prices 3198) pk3198.result = true := by decide +kernel
theorem ok3198 : Done EdenMoment.prices 3198 := ⟨Bundle0399.v6,pk3198,check3198⟩

private noncomputable def pk3199 : Packet EdenMoment.prices 3199 Bundle0399.v7 :=
  witness% EdenMoment.prices 3199 Zone399.valid7 Bundle0399.v7
private theorem check3199 : test 3199 Bundle0399.v7 (EdenMoment.prices 3199) pk3199.result = true := by decide +kernel
theorem ok3199 : Done EdenMoment.prices 3199 := ⟨Bundle0399.v7,pk3199,check3199⟩
theorem ready : Complete prices 3196 3200 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3196) (EdenMoment.single ok3197)) (EdenMoment.merge (EdenMoment.single ok3198) (EdenMoment.single ok3199)))
end TiltSeg0799
#print axioms TiltSeg0799.ready
