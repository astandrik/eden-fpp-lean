import TiltDB
import TiltImport
import Zone0379
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0758

private noncomputable def pk3032 : Packet EdenMoment.prices 3032 Bundle0379.v0 :=
  witness% EdenMoment.prices 3032 Zone379.valid0 Bundle0379.v0
private theorem check3032 : test 3032 Bundle0379.v0 (EdenMoment.prices 3032) pk3032.result = true := by decide +kernel
theorem ok3032 : Done EdenMoment.prices 3032 := ⟨Bundle0379.v0,pk3032,check3032⟩

private noncomputable def pk3033 : Packet EdenMoment.prices 3033 Bundle0379.v1 :=
  witness% EdenMoment.prices 3033 Zone379.valid1 Bundle0379.v1
private theorem check3033 : test 3033 Bundle0379.v1 (EdenMoment.prices 3033) pk3033.result = true := by decide +kernel
theorem ok3033 : Done EdenMoment.prices 3033 := ⟨Bundle0379.v1,pk3033,check3033⟩

private noncomputable def pk3034 : Packet EdenMoment.prices 3034 Bundle0379.v2 :=
  witness% EdenMoment.prices 3034 Zone379.valid2 Bundle0379.v2
private theorem check3034 : test 3034 Bundle0379.v2 (EdenMoment.prices 3034) pk3034.result = true := by decide +kernel
theorem ok3034 : Done EdenMoment.prices 3034 := ⟨Bundle0379.v2,pk3034,check3034⟩

private noncomputable def pk3035 : Packet EdenMoment.prices 3035 Bundle0379.v3 :=
  witness% EdenMoment.prices 3035 Zone379.valid3 Bundle0379.v3
private theorem check3035 : test 3035 Bundle0379.v3 (EdenMoment.prices 3035) pk3035.result = true := by decide +kernel
theorem ok3035 : Done EdenMoment.prices 3035 := ⟨Bundle0379.v3,pk3035,check3035⟩
theorem ready : Complete prices 3032 3036 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3032) (EdenMoment.single ok3033)) (EdenMoment.merge (EdenMoment.single ok3034) (EdenMoment.single ok3035)))
end TiltSeg0758
#print axioms TiltSeg0758.ready
