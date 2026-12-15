import TiltDB
import TiltImport
import Zone0399
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0798

private noncomputable def pk3192 : Packet EdenMoment.prices 3192 Bundle0399.v0 :=
  witness% EdenMoment.prices 3192 Zone399.valid0 Bundle0399.v0
private theorem check3192 : test 3192 Bundle0399.v0 (EdenMoment.prices 3192) pk3192.result = true := by decide +kernel
theorem ok3192 : Done EdenMoment.prices 3192 := ⟨Bundle0399.v0,pk3192,check3192⟩

private noncomputable def pk3193 : Packet EdenMoment.prices 3193 Bundle0399.v1 :=
  witness% EdenMoment.prices 3193 Zone399.valid1 Bundle0399.v1
private theorem check3193 : test 3193 Bundle0399.v1 (EdenMoment.prices 3193) pk3193.result = true := by decide +kernel
theorem ok3193 : Done EdenMoment.prices 3193 := ⟨Bundle0399.v1,pk3193,check3193⟩

private noncomputable def pk3194 : Packet EdenMoment.prices 3194 Bundle0399.v2 :=
  witness% EdenMoment.prices 3194 Zone399.valid2 Bundle0399.v2
private theorem check3194 : test 3194 Bundle0399.v2 (EdenMoment.prices 3194) pk3194.result = true := by decide +kernel
theorem ok3194 : Done EdenMoment.prices 3194 := ⟨Bundle0399.v2,pk3194,check3194⟩

private noncomputable def pk3195 : Packet EdenMoment.prices 3195 Bundle0399.v3 :=
  witness% EdenMoment.prices 3195 Zone399.valid3 Bundle0399.v3
private theorem check3195 : test 3195 Bundle0399.v3 (EdenMoment.prices 3195) pk3195.result = true := by decide +kernel
theorem ok3195 : Done EdenMoment.prices 3195 := ⟨Bundle0399.v3,pk3195,check3195⟩
theorem ready : Complete prices 3192 3196 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3192) (EdenMoment.single ok3193)) (EdenMoment.merge (EdenMoment.single ok3194) (EdenMoment.single ok3195)))
end TiltSeg0798
#print axioms TiltSeg0798.ready
