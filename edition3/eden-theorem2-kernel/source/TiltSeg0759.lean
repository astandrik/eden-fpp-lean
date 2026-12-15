import TiltDB
import TiltImport
import Zone0379
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0759

private noncomputable def pk3036 : Packet EdenMoment.prices 3036 Bundle0379.v4 :=
  witness% EdenMoment.prices 3036 Zone379.valid4 Bundle0379.v4
private theorem check3036 : test 3036 Bundle0379.v4 (EdenMoment.prices 3036) pk3036.result = true := by decide +kernel
theorem ok3036 : Done EdenMoment.prices 3036 := ⟨Bundle0379.v4,pk3036,check3036⟩

private noncomputable def pk3037 : Packet EdenMoment.prices 3037 Bundle0379.v5 :=
  witness% EdenMoment.prices 3037 Zone379.valid5 Bundle0379.v5
private theorem check3037 : test 3037 Bundle0379.v5 (EdenMoment.prices 3037) pk3037.result = true := by decide +kernel
theorem ok3037 : Done EdenMoment.prices 3037 := ⟨Bundle0379.v5,pk3037,check3037⟩

private noncomputable def pk3038 : Packet EdenMoment.prices 3038 Bundle0379.v6 :=
  witness% EdenMoment.prices 3038 Zone379.valid6 Bundle0379.v6
private theorem check3038 : test 3038 Bundle0379.v6 (EdenMoment.prices 3038) pk3038.result = true := by decide +kernel
theorem ok3038 : Done EdenMoment.prices 3038 := ⟨Bundle0379.v6,pk3038,check3038⟩

private noncomputable def pk3039 : Packet EdenMoment.prices 3039 Bundle0379.v7 :=
  witness% EdenMoment.prices 3039 Zone379.valid7 Bundle0379.v7
private theorem check3039 : test 3039 Bundle0379.v7 (EdenMoment.prices 3039) pk3039.result = true := by decide +kernel
theorem ok3039 : Done EdenMoment.prices 3039 := ⟨Bundle0379.v7,pk3039,check3039⟩
theorem ready : Complete prices 3036 3040 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3036) (EdenMoment.single ok3037)) (EdenMoment.merge (EdenMoment.single ok3038) (EdenMoment.single ok3039)))
end TiltSeg0759
#print axioms TiltSeg0759.ready
