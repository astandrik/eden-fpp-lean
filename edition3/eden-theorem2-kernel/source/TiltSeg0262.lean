import TiltDB
import TiltImport
import Zone0131
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0262

private noncomputable def pk1048 : Packet EdenMoment.prices 1048 Bundle0131.v0 :=
  witness% EdenMoment.prices 1048 Zone131.valid0 Bundle0131.v0
private theorem check1048 : test 1048 Bundle0131.v0 (EdenMoment.prices 1048) pk1048.result = true := by decide +kernel
theorem ok1048 : Done EdenMoment.prices 1048 := ⟨Bundle0131.v0,pk1048,check1048⟩

private noncomputable def pk1049 : Packet EdenMoment.prices 1049 Bundle0131.v1 :=
  witness% EdenMoment.prices 1049 Zone131.valid1 Bundle0131.v1
private theorem check1049 : test 1049 Bundle0131.v1 (EdenMoment.prices 1049) pk1049.result = true := by decide +kernel
theorem ok1049 : Done EdenMoment.prices 1049 := ⟨Bundle0131.v1,pk1049,check1049⟩

private noncomputable def pk1050 : Packet EdenMoment.prices 1050 Bundle0131.v2 :=
  witness% EdenMoment.prices 1050 Zone131.valid2 Bundle0131.v2
private theorem check1050 : test 1050 Bundle0131.v2 (EdenMoment.prices 1050) pk1050.result = true := by decide +kernel
theorem ok1050 : Done EdenMoment.prices 1050 := ⟨Bundle0131.v2,pk1050,check1050⟩

private noncomputable def pk1051 : Packet EdenMoment.prices 1051 Bundle0131.v3 :=
  witness% EdenMoment.prices 1051 Zone131.valid3 Bundle0131.v3
private theorem check1051 : test 1051 Bundle0131.v3 (EdenMoment.prices 1051) pk1051.result = true := by decide +kernel
theorem ok1051 : Done EdenMoment.prices 1051 := ⟨Bundle0131.v3,pk1051,check1051⟩
theorem ready : Complete prices 1048 1052 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1048) (EdenMoment.single ok1049)) (EdenMoment.merge (EdenMoment.single ok1050) (EdenMoment.single ok1051)))
end TiltSeg0262
#print axioms TiltSeg0262.ready
