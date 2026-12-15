import TiltDB
import TiltImport
import Zone0523
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1046

private noncomputable def pk4184 : Packet EdenMoment.prices 4184 Bundle0523.v0 :=
  witness% EdenMoment.prices 4184 Zone523.valid0 Bundle0523.v0
private theorem check4184 : test 4184 Bundle0523.v0 (EdenMoment.prices 4184) pk4184.result = true := by decide +kernel
theorem ok4184 : Done EdenMoment.prices 4184 := ⟨Bundle0523.v0,pk4184,check4184⟩

private noncomputable def pk4185 : Packet EdenMoment.prices 4185 Bundle0523.v1 :=
  witness% EdenMoment.prices 4185 Zone523.valid1 Bundle0523.v1
private theorem check4185 : test 4185 Bundle0523.v1 (EdenMoment.prices 4185) pk4185.result = true := by decide +kernel
theorem ok4185 : Done EdenMoment.prices 4185 := ⟨Bundle0523.v1,pk4185,check4185⟩

private noncomputable def pk4186 : Packet EdenMoment.prices 4186 Bundle0523.v2 :=
  witness% EdenMoment.prices 4186 Zone523.valid2 Bundle0523.v2
private theorem check4186 : test 4186 Bundle0523.v2 (EdenMoment.prices 4186) pk4186.result = true := by decide +kernel
theorem ok4186 : Done EdenMoment.prices 4186 := ⟨Bundle0523.v2,pk4186,check4186⟩

private noncomputable def pk4187 : Packet EdenMoment.prices 4187 Bundle0523.v3 :=
  witness% EdenMoment.prices 4187 Zone523.valid3 Bundle0523.v3
private theorem check4187 : test 4187 Bundle0523.v3 (EdenMoment.prices 4187) pk4187.result = true := by decide +kernel
theorem ok4187 : Done EdenMoment.prices 4187 := ⟨Bundle0523.v3,pk4187,check4187⟩
theorem ready : Complete prices 4184 4188 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4184) (EdenMoment.single ok4185)) (EdenMoment.merge (EdenMoment.single ok4186) (EdenMoment.single ok4187)))
end TiltSeg1046
#print axioms TiltSeg1046.ready
