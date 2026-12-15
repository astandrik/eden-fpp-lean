import TiltDB
import TiltImport
import Zone0661
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1322

private noncomputable def pk5288 : Packet EdenMoment.prices 5288 Bundle0661.v0 :=
  witness% EdenMoment.prices 5288 Zone661.valid0 Bundle0661.v0
private theorem check5288 : test 5288 Bundle0661.v0 (EdenMoment.prices 5288) pk5288.result = true := by decide +kernel
theorem ok5288 : Done EdenMoment.prices 5288 := ⟨Bundle0661.v0,pk5288,check5288⟩

private noncomputable def pk5289 : Packet EdenMoment.prices 5289 Bundle0661.v1 :=
  witness% EdenMoment.prices 5289 Zone661.valid1 Bundle0661.v1
private theorem check5289 : test 5289 Bundle0661.v1 (EdenMoment.prices 5289) pk5289.result = true := by decide +kernel
theorem ok5289 : Done EdenMoment.prices 5289 := ⟨Bundle0661.v1,pk5289,check5289⟩

private noncomputable def pk5290 : Packet EdenMoment.prices 5290 Bundle0661.v2 :=
  witness% EdenMoment.prices 5290 Zone661.valid2 Bundle0661.v2
private theorem check5290 : test 5290 Bundle0661.v2 (EdenMoment.prices 5290) pk5290.result = true := by decide +kernel
theorem ok5290 : Done EdenMoment.prices 5290 := ⟨Bundle0661.v2,pk5290,check5290⟩

private noncomputable def pk5291 : Packet EdenMoment.prices 5291 Bundle0661.v3 :=
  witness% EdenMoment.prices 5291 Zone661.valid3 Bundle0661.v3
private theorem check5291 : test 5291 Bundle0661.v3 (EdenMoment.prices 5291) pk5291.result = true := by decide +kernel
theorem ok5291 : Done EdenMoment.prices 5291 := ⟨Bundle0661.v3,pk5291,check5291⟩
theorem ready : Complete prices 5288 5292 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5288) (EdenMoment.single ok5289)) (EdenMoment.merge (EdenMoment.single ok5290) (EdenMoment.single ok5291)))
end TiltSeg1322
#print axioms TiltSeg1322.ready
