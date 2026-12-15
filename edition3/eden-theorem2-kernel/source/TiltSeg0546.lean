import TiltDB
import TiltImport
import Zone0273
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0546

private noncomputable def pk2184 : Packet EdenMoment.prices 2184 Bundle0273.v0 :=
  witness% EdenMoment.prices 2184 Zone273.valid0 Bundle0273.v0
private theorem check2184 : test 2184 Bundle0273.v0 (EdenMoment.prices 2184) pk2184.result = true := by decide +kernel
theorem ok2184 : Done EdenMoment.prices 2184 := ⟨Bundle0273.v0,pk2184,check2184⟩

private noncomputable def pk2185 : Packet EdenMoment.prices 2185 Bundle0273.v1 :=
  witness% EdenMoment.prices 2185 Zone273.valid1 Bundle0273.v1
private theorem check2185 : test 2185 Bundle0273.v1 (EdenMoment.prices 2185) pk2185.result = true := by decide +kernel
theorem ok2185 : Done EdenMoment.prices 2185 := ⟨Bundle0273.v1,pk2185,check2185⟩

private noncomputable def pk2186 : Packet EdenMoment.prices 2186 Bundle0273.v2 :=
  witness% EdenMoment.prices 2186 Zone273.valid2 Bundle0273.v2
private theorem check2186 : test 2186 Bundle0273.v2 (EdenMoment.prices 2186) pk2186.result = true := by decide +kernel
theorem ok2186 : Done EdenMoment.prices 2186 := ⟨Bundle0273.v2,pk2186,check2186⟩

private noncomputable def pk2187 : Packet EdenMoment.prices 2187 Bundle0273.v3 :=
  witness% EdenMoment.prices 2187 Zone273.valid3 Bundle0273.v3
private theorem check2187 : test 2187 Bundle0273.v3 (EdenMoment.prices 2187) pk2187.result = true := by decide +kernel
theorem ok2187 : Done EdenMoment.prices 2187 := ⟨Bundle0273.v3,pk2187,check2187⟩
theorem ready : Complete prices 2184 2188 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2184) (EdenMoment.single ok2185)) (EdenMoment.merge (EdenMoment.single ok2186) (EdenMoment.single ok2187)))
end TiltSeg0546
#print axioms TiltSeg0546.ready
