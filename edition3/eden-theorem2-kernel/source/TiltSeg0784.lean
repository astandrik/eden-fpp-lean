import TiltDB
import TiltImport
import Zone0392
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0784

private noncomputable def pk3136 : Packet EdenMoment.prices 3136 Bundle0392.v0 :=
  witness% EdenMoment.prices 3136 Zone392.valid0 Bundle0392.v0
private theorem check3136 : test 3136 Bundle0392.v0 (EdenMoment.prices 3136) pk3136.result = true := by decide +kernel
theorem ok3136 : Done EdenMoment.prices 3136 := ⟨Bundle0392.v0,pk3136,check3136⟩

private noncomputable def pk3137 : Packet EdenMoment.prices 3137 Bundle0392.v1 :=
  witness% EdenMoment.prices 3137 Zone392.valid1 Bundle0392.v1
private theorem check3137 : test 3137 Bundle0392.v1 (EdenMoment.prices 3137) pk3137.result = true := by decide +kernel
theorem ok3137 : Done EdenMoment.prices 3137 := ⟨Bundle0392.v1,pk3137,check3137⟩

private noncomputable def pk3138 : Packet EdenMoment.prices 3138 Bundle0392.v2 :=
  witness% EdenMoment.prices 3138 Zone392.valid2 Bundle0392.v2
private theorem check3138 : test 3138 Bundle0392.v2 (EdenMoment.prices 3138) pk3138.result = true := by decide +kernel
theorem ok3138 : Done EdenMoment.prices 3138 := ⟨Bundle0392.v2,pk3138,check3138⟩

private noncomputable def pk3139 : Packet EdenMoment.prices 3139 Bundle0392.v3 :=
  witness% EdenMoment.prices 3139 Zone392.valid3 Bundle0392.v3
private theorem check3139 : test 3139 Bundle0392.v3 (EdenMoment.prices 3139) pk3139.result = true := by decide +kernel
theorem ok3139 : Done EdenMoment.prices 3139 := ⟨Bundle0392.v3,pk3139,check3139⟩
theorem ready : Complete prices 3136 3140 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3136) (EdenMoment.single ok3137)) (EdenMoment.merge (EdenMoment.single ok3138) (EdenMoment.single ok3139)))
end TiltSeg0784
#print axioms TiltSeg0784.ready
