import TiltDB
import TiltImport
import Zone0028
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0057

private noncomputable def pk228 : Packet EdenMoment.prices 228 Bundle0028.v4 :=
  witness% EdenMoment.prices 228 Zone28.valid4 Bundle0028.v4
private theorem check228 : test 228 Bundle0028.v4 (EdenMoment.prices 228) pk228.result = true := by decide +kernel
theorem ok228 : Done EdenMoment.prices 228 := ⟨Bundle0028.v4,pk228,check228⟩

private noncomputable def pk229 : Packet EdenMoment.prices 229 Bundle0028.v5 :=
  witness% EdenMoment.prices 229 Zone28.valid5 Bundle0028.v5
private theorem check229 : test 229 Bundle0028.v5 (EdenMoment.prices 229) pk229.result = true := by decide +kernel
theorem ok229 : Done EdenMoment.prices 229 := ⟨Bundle0028.v5,pk229,check229⟩

private noncomputable def pk230 : Packet EdenMoment.prices 230 Bundle0028.v6 :=
  witness% EdenMoment.prices 230 Zone28.valid6 Bundle0028.v6
private theorem check230 : test 230 Bundle0028.v6 (EdenMoment.prices 230) pk230.result = true := by decide +kernel
theorem ok230 : Done EdenMoment.prices 230 := ⟨Bundle0028.v6,pk230,check230⟩

private noncomputable def pk231 : Packet EdenMoment.prices 231 Bundle0028.v7 :=
  witness% EdenMoment.prices 231 Zone28.valid7 Bundle0028.v7
private theorem check231 : test 231 Bundle0028.v7 (EdenMoment.prices 231) pk231.result = true := by decide +kernel
theorem ok231 : Done EdenMoment.prices 231 := ⟨Bundle0028.v7,pk231,check231⟩
theorem ready : Complete prices 228 232 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok228) (EdenMoment.single ok229)) (EdenMoment.merge (EdenMoment.single ok230) (EdenMoment.single ok231)))
end TiltSeg0057
#print axioms TiltSeg0057.ready
