import TiltDB
import TiltImport
import Zone0386
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0772

private noncomputable def pk3088 : Packet EdenMoment.prices 3088 Bundle0386.v0 :=
  witness% EdenMoment.prices 3088 Zone386.valid0 Bundle0386.v0
private theorem check3088 : test 3088 Bundle0386.v0 (EdenMoment.prices 3088) pk3088.result = true := by decide +kernel
theorem ok3088 : Done EdenMoment.prices 3088 := ⟨Bundle0386.v0,pk3088,check3088⟩

private noncomputable def pk3089 : Packet EdenMoment.prices 3089 Bundle0386.v1 :=
  witness% EdenMoment.prices 3089 Zone386.valid1 Bundle0386.v1
private theorem check3089 : test 3089 Bundle0386.v1 (EdenMoment.prices 3089) pk3089.result = true := by decide +kernel
theorem ok3089 : Done EdenMoment.prices 3089 := ⟨Bundle0386.v1,pk3089,check3089⟩

private noncomputable def pk3090 : Packet EdenMoment.prices 3090 Bundle0386.v2 :=
  witness% EdenMoment.prices 3090 Zone386.valid2 Bundle0386.v2
private theorem check3090 : test 3090 Bundle0386.v2 (EdenMoment.prices 3090) pk3090.result = true := by decide +kernel
theorem ok3090 : Done EdenMoment.prices 3090 := ⟨Bundle0386.v2,pk3090,check3090⟩

private noncomputable def pk3091 : Packet EdenMoment.prices 3091 Bundle0386.v3 :=
  witness% EdenMoment.prices 3091 Zone386.valid3 Bundle0386.v3
private theorem check3091 : test 3091 Bundle0386.v3 (EdenMoment.prices 3091) pk3091.result = true := by decide +kernel
theorem ok3091 : Done EdenMoment.prices 3091 := ⟨Bundle0386.v3,pk3091,check3091⟩
theorem ready : Complete prices 3088 3092 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3088) (EdenMoment.single ok3089)) (EdenMoment.merge (EdenMoment.single ok3090) (EdenMoment.single ok3091)))
end TiltSeg0772
#print axioms TiltSeg0772.ready
