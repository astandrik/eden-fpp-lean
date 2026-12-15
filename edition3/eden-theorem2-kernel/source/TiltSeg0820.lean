import TiltDB
import TiltImport
import Zone0410
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0820

private noncomputable def pk3280 : Packet EdenMoment.prices 3280 Bundle0410.v0 :=
  witness% EdenMoment.prices 3280 Zone410.valid0 Bundle0410.v0
private theorem check3280 : test 3280 Bundle0410.v0 (EdenMoment.prices 3280) pk3280.result = true := by decide +kernel
theorem ok3280 : Done EdenMoment.prices 3280 := ⟨Bundle0410.v0,pk3280,check3280⟩

private noncomputable def pk3281 : Packet EdenMoment.prices 3281 Bundle0410.v1 :=
  witness% EdenMoment.prices 3281 Zone410.valid1 Bundle0410.v1
private theorem check3281 : test 3281 Bundle0410.v1 (EdenMoment.prices 3281) pk3281.result = true := by decide +kernel
theorem ok3281 : Done EdenMoment.prices 3281 := ⟨Bundle0410.v1,pk3281,check3281⟩

private noncomputable def pk3282 : Packet EdenMoment.prices 3282 Bundle0410.v2 :=
  witness% EdenMoment.prices 3282 Zone410.valid2 Bundle0410.v2
private theorem check3282 : test 3282 Bundle0410.v2 (EdenMoment.prices 3282) pk3282.result = true := by decide +kernel
theorem ok3282 : Done EdenMoment.prices 3282 := ⟨Bundle0410.v2,pk3282,check3282⟩

private noncomputable def pk3283 : Packet EdenMoment.prices 3283 Bundle0410.v3 :=
  witness% EdenMoment.prices 3283 Zone410.valid3 Bundle0410.v3
private theorem check3283 : test 3283 Bundle0410.v3 (EdenMoment.prices 3283) pk3283.result = true := by decide +kernel
theorem ok3283 : Done EdenMoment.prices 3283 := ⟨Bundle0410.v3,pk3283,check3283⟩
theorem ready : Complete prices 3280 3284 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3280) (EdenMoment.single ok3281)) (EdenMoment.merge (EdenMoment.single ok3282) (EdenMoment.single ok3283)))
end TiltSeg0820
#print axioms TiltSeg0820.ready
