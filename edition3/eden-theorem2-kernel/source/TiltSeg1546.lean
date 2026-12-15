import TiltDB
import TiltImport
import Zone0773
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1546

private noncomputable def pk6184 : Packet EdenMoment.prices 6184 Bundle0773.v0 :=
  witness% EdenMoment.prices 6184 Zone773.valid0 Bundle0773.v0
private theorem check6184 : test 6184 Bundle0773.v0 (EdenMoment.prices 6184) pk6184.result = true := by decide +kernel
theorem ok6184 : Done EdenMoment.prices 6184 := ⟨Bundle0773.v0,pk6184,check6184⟩

private noncomputable def pk6185 : Packet EdenMoment.prices 6185 Bundle0773.v1 :=
  witness% EdenMoment.prices 6185 Zone773.valid1 Bundle0773.v1
private theorem check6185 : test 6185 Bundle0773.v1 (EdenMoment.prices 6185) pk6185.result = true := by decide +kernel
theorem ok6185 : Done EdenMoment.prices 6185 := ⟨Bundle0773.v1,pk6185,check6185⟩

private noncomputable def pk6186 : Packet EdenMoment.prices 6186 Bundle0773.v2 :=
  witness% EdenMoment.prices 6186 Zone773.valid2 Bundle0773.v2
private theorem check6186 : test 6186 Bundle0773.v2 (EdenMoment.prices 6186) pk6186.result = true := by decide +kernel
theorem ok6186 : Done EdenMoment.prices 6186 := ⟨Bundle0773.v2,pk6186,check6186⟩

private noncomputable def pk6187 : Packet EdenMoment.prices 6187 Bundle0773.v3 :=
  witness% EdenMoment.prices 6187 Zone773.valid3 Bundle0773.v3
private theorem check6187 : test 6187 Bundle0773.v3 (EdenMoment.prices 6187) pk6187.result = true := by decide +kernel
theorem ok6187 : Done EdenMoment.prices 6187 := ⟨Bundle0773.v3,pk6187,check6187⟩
theorem ready : Complete prices 6184 6188 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6184) (EdenMoment.single ok6185)) (EdenMoment.merge (EdenMoment.single ok6186) (EdenMoment.single ok6187)))
end TiltSeg1546
#print axioms TiltSeg1546.ready
