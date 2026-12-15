import TiltDB
import TiltImport
import Zone0403
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0807

private noncomputable def pk3228 : Packet EdenMoment.prices 3228 Bundle0403.v4 :=
  witness% EdenMoment.prices 3228 Zone403.valid4 Bundle0403.v4
private theorem check3228 : test 3228 Bundle0403.v4 (EdenMoment.prices 3228) pk3228.result = true := by decide +kernel
theorem ok3228 : Done EdenMoment.prices 3228 := ⟨Bundle0403.v4,pk3228,check3228⟩

private noncomputable def pk3229 : Packet EdenMoment.prices 3229 Bundle0403.v5 :=
  witness% EdenMoment.prices 3229 Zone403.valid5 Bundle0403.v5
private theorem check3229 : test 3229 Bundle0403.v5 (EdenMoment.prices 3229) pk3229.result = true := by decide +kernel
theorem ok3229 : Done EdenMoment.prices 3229 := ⟨Bundle0403.v5,pk3229,check3229⟩

private noncomputable def pk3230 : Packet EdenMoment.prices 3230 Bundle0403.v6 :=
  witness% EdenMoment.prices 3230 Zone403.valid6 Bundle0403.v6
private theorem check3230 : test 3230 Bundle0403.v6 (EdenMoment.prices 3230) pk3230.result = true := by decide +kernel
theorem ok3230 : Done EdenMoment.prices 3230 := ⟨Bundle0403.v6,pk3230,check3230⟩

private noncomputable def pk3231 : Packet EdenMoment.prices 3231 Bundle0403.v7 :=
  witness% EdenMoment.prices 3231 Zone403.valid7 Bundle0403.v7
private theorem check3231 : test 3231 Bundle0403.v7 (EdenMoment.prices 3231) pk3231.result = true := by decide +kernel
theorem ok3231 : Done EdenMoment.prices 3231 := ⟨Bundle0403.v7,pk3231,check3231⟩
theorem ready : Complete prices 3228 3232 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3228) (EdenMoment.single ok3229)) (EdenMoment.merge (EdenMoment.single ok3230) (EdenMoment.single ok3231)))
end TiltSeg0807
#print axioms TiltSeg0807.ready
