import TiltDB
import TiltImport
import Zone0407
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0814

private noncomputable def pk3256 : Packet EdenMoment.prices 3256 Bundle0407.v0 :=
  witness% EdenMoment.prices 3256 Zone407.valid0 Bundle0407.v0
private theorem check3256 : test 3256 Bundle0407.v0 (EdenMoment.prices 3256) pk3256.result = true := by decide +kernel
theorem ok3256 : Done EdenMoment.prices 3256 := ⟨Bundle0407.v0,pk3256,check3256⟩

private noncomputable def pk3257 : Packet EdenMoment.prices 3257 Bundle0407.v1 :=
  witness% EdenMoment.prices 3257 Zone407.valid1 Bundle0407.v1
private theorem check3257 : test 3257 Bundle0407.v1 (EdenMoment.prices 3257) pk3257.result = true := by decide +kernel
theorem ok3257 : Done EdenMoment.prices 3257 := ⟨Bundle0407.v1,pk3257,check3257⟩

private noncomputable def pk3258 : Packet EdenMoment.prices 3258 Bundle0407.v2 :=
  witness% EdenMoment.prices 3258 Zone407.valid2 Bundle0407.v2
private theorem check3258 : test 3258 Bundle0407.v2 (EdenMoment.prices 3258) pk3258.result = true := by decide +kernel
theorem ok3258 : Done EdenMoment.prices 3258 := ⟨Bundle0407.v2,pk3258,check3258⟩

private noncomputable def pk3259 : Packet EdenMoment.prices 3259 Bundle0407.v3 :=
  witness% EdenMoment.prices 3259 Zone407.valid3 Bundle0407.v3
private theorem check3259 : test 3259 Bundle0407.v3 (EdenMoment.prices 3259) pk3259.result = true := by decide +kernel
theorem ok3259 : Done EdenMoment.prices 3259 := ⟨Bundle0407.v3,pk3259,check3259⟩
theorem ready : Complete prices 3256 3260 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3256) (EdenMoment.single ok3257)) (EdenMoment.merge (EdenMoment.single ok3258) (EdenMoment.single ok3259)))
end TiltSeg0814
#print axioms TiltSeg0814.ready
