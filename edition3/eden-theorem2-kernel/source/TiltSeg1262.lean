import TiltDB
import TiltImport
import Zone0631
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1262

private noncomputable def pk5048 : Packet EdenMoment.prices 5048 Bundle0631.v0 :=
  witness% EdenMoment.prices 5048 Zone631.valid0 Bundle0631.v0
private theorem check5048 : test 5048 Bundle0631.v0 (EdenMoment.prices 5048) pk5048.result = true := by decide +kernel
theorem ok5048 : Done EdenMoment.prices 5048 := ⟨Bundle0631.v0,pk5048,check5048⟩

private noncomputable def pk5049 : Packet EdenMoment.prices 5049 Bundle0631.v1 :=
  witness% EdenMoment.prices 5049 Zone631.valid1 Bundle0631.v1
private theorem check5049 : test 5049 Bundle0631.v1 (EdenMoment.prices 5049) pk5049.result = true := by decide +kernel
theorem ok5049 : Done EdenMoment.prices 5049 := ⟨Bundle0631.v1,pk5049,check5049⟩

private noncomputable def pk5050 : Packet EdenMoment.prices 5050 Bundle0631.v2 :=
  witness% EdenMoment.prices 5050 Zone631.valid2 Bundle0631.v2
private theorem check5050 : test 5050 Bundle0631.v2 (EdenMoment.prices 5050) pk5050.result = true := by decide +kernel
theorem ok5050 : Done EdenMoment.prices 5050 := ⟨Bundle0631.v2,pk5050,check5050⟩

private noncomputable def pk5051 : Packet EdenMoment.prices 5051 Bundle0631.v3 :=
  witness% EdenMoment.prices 5051 Zone631.valid3 Bundle0631.v3
private theorem check5051 : test 5051 Bundle0631.v3 (EdenMoment.prices 5051) pk5051.result = true := by decide +kernel
theorem ok5051 : Done EdenMoment.prices 5051 := ⟨Bundle0631.v3,pk5051,check5051⟩
theorem ready : Complete prices 5048 5052 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5048) (EdenMoment.single ok5049)) (EdenMoment.merge (EdenMoment.single ok5050) (EdenMoment.single ok5051)))
end TiltSeg1262
#print axioms TiltSeg1262.ready
