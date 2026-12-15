import TiltDB
import TiltImport
import Zone0406
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0812

private noncomputable def pk3248 : Packet EdenMoment.prices 3248 Bundle0406.v0 :=
  witness% EdenMoment.prices 3248 Zone406.valid0 Bundle0406.v0
private theorem check3248 : test 3248 Bundle0406.v0 (EdenMoment.prices 3248) pk3248.result = true := by decide +kernel
theorem ok3248 : Done EdenMoment.prices 3248 := ⟨Bundle0406.v0,pk3248,check3248⟩

private noncomputable def pk3249 : Packet EdenMoment.prices 3249 Bundle0406.v1 :=
  witness% EdenMoment.prices 3249 Zone406.valid1 Bundle0406.v1
private theorem check3249 : test 3249 Bundle0406.v1 (EdenMoment.prices 3249) pk3249.result = true := by decide +kernel
theorem ok3249 : Done EdenMoment.prices 3249 := ⟨Bundle0406.v1,pk3249,check3249⟩

private noncomputable def pk3250 : Packet EdenMoment.prices 3250 Bundle0406.v2 :=
  witness% EdenMoment.prices 3250 Zone406.valid2 Bundle0406.v2
private theorem check3250 : test 3250 Bundle0406.v2 (EdenMoment.prices 3250) pk3250.result = true := by decide +kernel
theorem ok3250 : Done EdenMoment.prices 3250 := ⟨Bundle0406.v2,pk3250,check3250⟩

private noncomputable def pk3251 : Packet EdenMoment.prices 3251 Bundle0406.v3 :=
  witness% EdenMoment.prices 3251 Zone406.valid3 Bundle0406.v3
private theorem check3251 : test 3251 Bundle0406.v3 (EdenMoment.prices 3251) pk3251.result = true := by decide +kernel
theorem ok3251 : Done EdenMoment.prices 3251 := ⟨Bundle0406.v3,pk3251,check3251⟩
theorem ready : Complete prices 3248 3252 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3248) (EdenMoment.single ok3249)) (EdenMoment.merge (EdenMoment.single ok3250) (EdenMoment.single ok3251)))
end TiltSeg0812
#print axioms TiltSeg0812.ready
