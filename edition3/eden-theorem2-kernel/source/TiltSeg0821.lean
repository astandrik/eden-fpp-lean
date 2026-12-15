import TiltDB
import TiltImport
import Zone0410
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0821

private noncomputable def pk3284 : Packet EdenMoment.prices 3284 Bundle0410.v4 :=
  witness% EdenMoment.prices 3284 Zone410.valid4 Bundle0410.v4
private theorem check3284 : test 3284 Bundle0410.v4 (EdenMoment.prices 3284) pk3284.result = true := by decide +kernel
theorem ok3284 : Done EdenMoment.prices 3284 := ⟨Bundle0410.v4,pk3284,check3284⟩

private noncomputable def pk3285 : Packet EdenMoment.prices 3285 Bundle0410.v5 :=
  witness% EdenMoment.prices 3285 Zone410.valid5 Bundle0410.v5
private theorem check3285 : test 3285 Bundle0410.v5 (EdenMoment.prices 3285) pk3285.result = true := by decide +kernel
theorem ok3285 : Done EdenMoment.prices 3285 := ⟨Bundle0410.v5,pk3285,check3285⟩

private noncomputable def pk3286 : Packet EdenMoment.prices 3286 Bundle0410.v6 :=
  witness% EdenMoment.prices 3286 Zone410.valid6 Bundle0410.v6
private theorem check3286 : test 3286 Bundle0410.v6 (EdenMoment.prices 3286) pk3286.result = true := by decide +kernel
theorem ok3286 : Done EdenMoment.prices 3286 := ⟨Bundle0410.v6,pk3286,check3286⟩

private noncomputable def pk3287 : Packet EdenMoment.prices 3287 Bundle0410.v7 :=
  witness% EdenMoment.prices 3287 Zone410.valid7 Bundle0410.v7
private theorem check3287 : test 3287 Bundle0410.v7 (EdenMoment.prices 3287) pk3287.result = true := by decide +kernel
theorem ok3287 : Done EdenMoment.prices 3287 := ⟨Bundle0410.v7,pk3287,check3287⟩
theorem ready : Complete prices 3284 3288 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3284) (EdenMoment.single ok3285)) (EdenMoment.merge (EdenMoment.single ok3286) (EdenMoment.single ok3287)))
end TiltSeg0821
#print axioms TiltSeg0821.ready
