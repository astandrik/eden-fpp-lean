import TiltDB
import TiltImport
import Zone0395
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0791

private noncomputable def pk3164 : Packet EdenMoment.prices 3164 Bundle0395.v4 :=
  witness% EdenMoment.prices 3164 Zone395.valid4 Bundle0395.v4
private theorem check3164 : test 3164 Bundle0395.v4 (EdenMoment.prices 3164) pk3164.result = true := by decide +kernel
theorem ok3164 : Done EdenMoment.prices 3164 := ⟨Bundle0395.v4,pk3164,check3164⟩

private noncomputable def pk3165 : Packet EdenMoment.prices 3165 Bundle0395.v5 :=
  witness% EdenMoment.prices 3165 Zone395.valid5 Bundle0395.v5
private theorem check3165 : test 3165 Bundle0395.v5 (EdenMoment.prices 3165) pk3165.result = true := by decide +kernel
theorem ok3165 : Done EdenMoment.prices 3165 := ⟨Bundle0395.v5,pk3165,check3165⟩

private noncomputable def pk3166 : Packet EdenMoment.prices 3166 Bundle0395.v6 :=
  witness% EdenMoment.prices 3166 Zone395.valid6 Bundle0395.v6
private theorem check3166 : test 3166 Bundle0395.v6 (EdenMoment.prices 3166) pk3166.result = true := by decide +kernel
theorem ok3166 : Done EdenMoment.prices 3166 := ⟨Bundle0395.v6,pk3166,check3166⟩

private noncomputable def pk3167 : Packet EdenMoment.prices 3167 Bundle0395.v7 :=
  witness% EdenMoment.prices 3167 Zone395.valid7 Bundle0395.v7
private theorem check3167 : test 3167 Bundle0395.v7 (EdenMoment.prices 3167) pk3167.result = true := by decide +kernel
theorem ok3167 : Done EdenMoment.prices 3167 := ⟨Bundle0395.v7,pk3167,check3167⟩
theorem ready : Complete prices 3164 3168 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3164) (EdenMoment.single ok3165)) (EdenMoment.merge (EdenMoment.single ok3166) (EdenMoment.single ok3167)))
end TiltSeg0791
#print axioms TiltSeg0791.ready
