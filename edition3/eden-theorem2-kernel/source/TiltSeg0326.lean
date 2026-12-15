import TiltDB
import TiltImport
import Zone0163
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0326

private noncomputable def pk1304 : Packet EdenMoment.prices 1304 Bundle0163.v0 :=
  witness% EdenMoment.prices 1304 Zone163.valid0 Bundle0163.v0
private theorem check1304 : test 1304 Bundle0163.v0 (EdenMoment.prices 1304) pk1304.result = true := by decide +kernel
theorem ok1304 : Done EdenMoment.prices 1304 := ⟨Bundle0163.v0,pk1304,check1304⟩

private noncomputable def pk1305 : Packet EdenMoment.prices 1305 Bundle0163.v1 :=
  witness% EdenMoment.prices 1305 Zone163.valid1 Bundle0163.v1
private theorem check1305 : test 1305 Bundle0163.v1 (EdenMoment.prices 1305) pk1305.result = true := by decide +kernel
theorem ok1305 : Done EdenMoment.prices 1305 := ⟨Bundle0163.v1,pk1305,check1305⟩

private noncomputable def pk1306 : Packet EdenMoment.prices 1306 Bundle0163.v2 :=
  witness% EdenMoment.prices 1306 Zone163.valid2 Bundle0163.v2
private theorem check1306 : test 1306 Bundle0163.v2 (EdenMoment.prices 1306) pk1306.result = true := by decide +kernel
theorem ok1306 : Done EdenMoment.prices 1306 := ⟨Bundle0163.v2,pk1306,check1306⟩

private noncomputable def pk1307 : Packet EdenMoment.prices 1307 Bundle0163.v3 :=
  witness% EdenMoment.prices 1307 Zone163.valid3 Bundle0163.v3
private theorem check1307 : test 1307 Bundle0163.v3 (EdenMoment.prices 1307) pk1307.result = true := by decide +kernel
theorem ok1307 : Done EdenMoment.prices 1307 := ⟨Bundle0163.v3,pk1307,check1307⟩
theorem ready : Complete prices 1304 1308 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1304) (EdenMoment.single ok1305)) (EdenMoment.merge (EdenMoment.single ok1306) (EdenMoment.single ok1307)))
end TiltSeg0326
#print axioms TiltSeg0326.ready
