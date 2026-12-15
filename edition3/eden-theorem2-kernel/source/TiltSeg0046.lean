import TiltDB
import TiltImport
import Zone0023
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0046

private noncomputable def pk184 : Packet EdenMoment.prices 184 Bundle0023.v0 :=
  witness% EdenMoment.prices 184 Zone23.valid0 Bundle0023.v0
private theorem check184 : test 184 Bundle0023.v0 (EdenMoment.prices 184) pk184.result = true := by decide +kernel
theorem ok184 : Done EdenMoment.prices 184 := ⟨Bundle0023.v0,pk184,check184⟩

private noncomputable def pk185 : Packet EdenMoment.prices 185 Bundle0023.v1 :=
  witness% EdenMoment.prices 185 Zone23.valid1 Bundle0023.v1
private theorem check185 : test 185 Bundle0023.v1 (EdenMoment.prices 185) pk185.result = true := by decide +kernel
theorem ok185 : Done EdenMoment.prices 185 := ⟨Bundle0023.v1,pk185,check185⟩

private noncomputable def pk186 : Packet EdenMoment.prices 186 Bundle0023.v2 :=
  witness% EdenMoment.prices 186 Zone23.valid2 Bundle0023.v2
private theorem check186 : test 186 Bundle0023.v2 (EdenMoment.prices 186) pk186.result = true := by decide +kernel
theorem ok186 : Done EdenMoment.prices 186 := ⟨Bundle0023.v2,pk186,check186⟩

private noncomputable def pk187 : Packet EdenMoment.prices 187 Bundle0023.v3 :=
  witness% EdenMoment.prices 187 Zone23.valid3 Bundle0023.v3
private theorem check187 : test 187 Bundle0023.v3 (EdenMoment.prices 187) pk187.result = true := by decide +kernel
theorem ok187 : Done EdenMoment.prices 187 := ⟨Bundle0023.v3,pk187,check187⟩
theorem ready : Complete prices 184 188 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok184) (EdenMoment.single ok185)) (EdenMoment.merge (EdenMoment.single ok186) (EdenMoment.single ok187)))
end TiltSeg0046
#print axioms TiltSeg0046.ready
