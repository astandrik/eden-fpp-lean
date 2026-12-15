import TiltDB
import TiltImport
import Zone0398
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0796

private noncomputable def pk3184 : Packet EdenMoment.prices 3184 Bundle0398.v0 :=
  witness% EdenMoment.prices 3184 Zone398.valid0 Bundle0398.v0
private theorem check3184 : test 3184 Bundle0398.v0 (EdenMoment.prices 3184) pk3184.result = true := by decide +kernel
theorem ok3184 : Done EdenMoment.prices 3184 := ⟨Bundle0398.v0,pk3184,check3184⟩

private noncomputable def pk3185 : Packet EdenMoment.prices 3185 Bundle0398.v1 :=
  witness% EdenMoment.prices 3185 Zone398.valid1 Bundle0398.v1
private theorem check3185 : test 3185 Bundle0398.v1 (EdenMoment.prices 3185) pk3185.result = true := by decide +kernel
theorem ok3185 : Done EdenMoment.prices 3185 := ⟨Bundle0398.v1,pk3185,check3185⟩

private noncomputable def pk3186 : Packet EdenMoment.prices 3186 Bundle0398.v2 :=
  witness% EdenMoment.prices 3186 Zone398.valid2 Bundle0398.v2
private theorem check3186 : test 3186 Bundle0398.v2 (EdenMoment.prices 3186) pk3186.result = true := by decide +kernel
theorem ok3186 : Done EdenMoment.prices 3186 := ⟨Bundle0398.v2,pk3186,check3186⟩

private noncomputable def pk3187 : Packet EdenMoment.prices 3187 Bundle0398.v3 :=
  witness% EdenMoment.prices 3187 Zone398.valid3 Bundle0398.v3
private theorem check3187 : test 3187 Bundle0398.v3 (EdenMoment.prices 3187) pk3187.result = true := by decide +kernel
theorem ok3187 : Done EdenMoment.prices 3187 := ⟨Bundle0398.v3,pk3187,check3187⟩
theorem ready : Complete prices 3184 3188 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3184) (EdenMoment.single ok3185)) (EdenMoment.merge (EdenMoment.single ok3186) (EdenMoment.single ok3187)))
end TiltSeg0796
#print axioms TiltSeg0796.ready
