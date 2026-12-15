import TiltDB
import TiltImport
import Zone0026
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0052

private noncomputable def pk208 : Packet EdenMoment.prices 208 Bundle0026.v0 :=
  witness% EdenMoment.prices 208 Zone26.valid0 Bundle0026.v0
private theorem check208 : test 208 Bundle0026.v0 (EdenMoment.prices 208) pk208.result = true := by decide +kernel
theorem ok208 : Done EdenMoment.prices 208 := ⟨Bundle0026.v0,pk208,check208⟩

private noncomputable def pk209 : Packet EdenMoment.prices 209 Bundle0026.v1 :=
  witness% EdenMoment.prices 209 Zone26.valid1 Bundle0026.v1
private theorem check209 : test 209 Bundle0026.v1 (EdenMoment.prices 209) pk209.result = true := by decide +kernel
theorem ok209 : Done EdenMoment.prices 209 := ⟨Bundle0026.v1,pk209,check209⟩

private noncomputable def pk210 : Packet EdenMoment.prices 210 Bundle0026.v2 :=
  witness% EdenMoment.prices 210 Zone26.valid2 Bundle0026.v2
private theorem check210 : test 210 Bundle0026.v2 (EdenMoment.prices 210) pk210.result = true := by decide +kernel
theorem ok210 : Done EdenMoment.prices 210 := ⟨Bundle0026.v2,pk210,check210⟩

private noncomputable def pk211 : Packet EdenMoment.prices 211 Bundle0026.v3 :=
  witness% EdenMoment.prices 211 Zone26.valid3 Bundle0026.v3
private theorem check211 : test 211 Bundle0026.v3 (EdenMoment.prices 211) pk211.result = true := by decide +kernel
theorem ok211 : Done EdenMoment.prices 211 := ⟨Bundle0026.v3,pk211,check211⟩
theorem ready : Complete prices 208 212 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok208) (EdenMoment.single ok209)) (EdenMoment.merge (EdenMoment.single ok210) (EdenMoment.single ok211)))
end TiltSeg0052
#print axioms TiltSeg0052.ready
