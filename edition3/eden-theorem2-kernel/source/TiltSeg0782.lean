import TiltDB
import TiltImport
import Zone0391
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0782

private noncomputable def pk3128 : Packet EdenMoment.prices 3128 Bundle0391.v0 :=
  witness% EdenMoment.prices 3128 Zone391.valid0 Bundle0391.v0
private theorem check3128 : test 3128 Bundle0391.v0 (EdenMoment.prices 3128) pk3128.result = true := by decide +kernel
theorem ok3128 : Done EdenMoment.prices 3128 := ⟨Bundle0391.v0,pk3128,check3128⟩

private noncomputable def pk3129 : Packet EdenMoment.prices 3129 Bundle0391.v1 :=
  witness% EdenMoment.prices 3129 Zone391.valid1 Bundle0391.v1
private theorem check3129 : test 3129 Bundle0391.v1 (EdenMoment.prices 3129) pk3129.result = true := by decide +kernel
theorem ok3129 : Done EdenMoment.prices 3129 := ⟨Bundle0391.v1,pk3129,check3129⟩

private noncomputable def pk3130 : Packet EdenMoment.prices 3130 Bundle0391.v2 :=
  witness% EdenMoment.prices 3130 Zone391.valid2 Bundle0391.v2
private theorem check3130 : test 3130 Bundle0391.v2 (EdenMoment.prices 3130) pk3130.result = true := by decide +kernel
theorem ok3130 : Done EdenMoment.prices 3130 := ⟨Bundle0391.v2,pk3130,check3130⟩

private noncomputable def pk3131 : Packet EdenMoment.prices 3131 Bundle0391.v3 :=
  witness% EdenMoment.prices 3131 Zone391.valid3 Bundle0391.v3
private theorem check3131 : test 3131 Bundle0391.v3 (EdenMoment.prices 3131) pk3131.result = true := by decide +kernel
theorem ok3131 : Done EdenMoment.prices 3131 := ⟨Bundle0391.v3,pk3131,check3131⟩
theorem ready : Complete prices 3128 3132 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3128) (EdenMoment.single ok3129)) (EdenMoment.merge (EdenMoment.single ok3130) (EdenMoment.single ok3131)))
end TiltSeg0782
#print axioms TiltSeg0782.ready
