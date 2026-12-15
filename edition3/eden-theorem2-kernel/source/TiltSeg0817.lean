import TiltDB
import TiltImport
import Zone0408
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0817

private noncomputable def pk3268 : Packet EdenMoment.prices 3268 Bundle0408.v4 :=
  witness% EdenMoment.prices 3268 Zone408.valid4 Bundle0408.v4
private theorem check3268 : test 3268 Bundle0408.v4 (EdenMoment.prices 3268) pk3268.result = true := by decide +kernel
theorem ok3268 : Done EdenMoment.prices 3268 := ⟨Bundle0408.v4,pk3268,check3268⟩

private noncomputable def pk3269 : Packet EdenMoment.prices 3269 Bundle0408.v5 :=
  witness% EdenMoment.prices 3269 Zone408.valid5 Bundle0408.v5
private theorem check3269 : test 3269 Bundle0408.v5 (EdenMoment.prices 3269) pk3269.result = true := by decide +kernel
theorem ok3269 : Done EdenMoment.prices 3269 := ⟨Bundle0408.v5,pk3269,check3269⟩

private noncomputable def pk3270 : Packet EdenMoment.prices 3270 Bundle0408.v6 :=
  witness% EdenMoment.prices 3270 Zone408.valid6 Bundle0408.v6
private theorem check3270 : test 3270 Bundle0408.v6 (EdenMoment.prices 3270) pk3270.result = true := by decide +kernel
theorem ok3270 : Done EdenMoment.prices 3270 := ⟨Bundle0408.v6,pk3270,check3270⟩

private noncomputable def pk3271 : Packet EdenMoment.prices 3271 Bundle0408.v7 :=
  witness% EdenMoment.prices 3271 Zone408.valid7 Bundle0408.v7
private theorem check3271 : test 3271 Bundle0408.v7 (EdenMoment.prices 3271) pk3271.result = true := by decide +kernel
theorem ok3271 : Done EdenMoment.prices 3271 := ⟨Bundle0408.v7,pk3271,check3271⟩
theorem ready : Complete prices 3268 3272 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3268) (EdenMoment.single ok3269)) (EdenMoment.merge (EdenMoment.single ok3270) (EdenMoment.single ok3271)))
end TiltSeg0817
#print axioms TiltSeg0817.ready
