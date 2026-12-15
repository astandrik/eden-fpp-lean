import TiltDB
import TiltImport
import Zone0654
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1308

private noncomputable def pk5232 : Packet EdenMoment.prices 5232 Bundle0654.v0 :=
  witness% EdenMoment.prices 5232 Zone654.valid0 Bundle0654.v0
private theorem check5232 : test 5232 Bundle0654.v0 (EdenMoment.prices 5232) pk5232.result = true := by decide +kernel
theorem ok5232 : Done EdenMoment.prices 5232 := ⟨Bundle0654.v0,pk5232,check5232⟩

private noncomputable def pk5233 : Packet EdenMoment.prices 5233 Bundle0654.v1 :=
  witness% EdenMoment.prices 5233 Zone654.valid1 Bundle0654.v1
private theorem check5233 : test 5233 Bundle0654.v1 (EdenMoment.prices 5233) pk5233.result = true := by decide +kernel
theorem ok5233 : Done EdenMoment.prices 5233 := ⟨Bundle0654.v1,pk5233,check5233⟩

private noncomputable def pk5234 : Packet EdenMoment.prices 5234 Bundle0654.v2 :=
  witness% EdenMoment.prices 5234 Zone654.valid2 Bundle0654.v2
private theorem check5234 : test 5234 Bundle0654.v2 (EdenMoment.prices 5234) pk5234.result = true := by decide +kernel
theorem ok5234 : Done EdenMoment.prices 5234 := ⟨Bundle0654.v2,pk5234,check5234⟩

private noncomputable def pk5235 : Packet EdenMoment.prices 5235 Bundle0654.v3 :=
  witness% EdenMoment.prices 5235 Zone654.valid3 Bundle0654.v3
private theorem check5235 : test 5235 Bundle0654.v3 (EdenMoment.prices 5235) pk5235.result = true := by decide +kernel
theorem ok5235 : Done EdenMoment.prices 5235 := ⟨Bundle0654.v3,pk5235,check5235⟩
theorem ready : Complete prices 5232 5236 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5232) (EdenMoment.single ok5233)) (EdenMoment.merge (EdenMoment.single ok5234) (EdenMoment.single ok5235)))
end TiltSeg1308
#print axioms TiltSeg1308.ready
