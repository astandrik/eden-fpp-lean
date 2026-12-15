import TiltDB
import TiltImport
import Zone0036
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0072

private noncomputable def pk288 : Packet EdenMoment.prices 288 Bundle0036.v0 :=
  witness% EdenMoment.prices 288 Zone36.valid0 Bundle0036.v0
private theorem check288 : test 288 Bundle0036.v0 (EdenMoment.prices 288) pk288.result = true := by decide +kernel
theorem ok288 : Done EdenMoment.prices 288 := ⟨Bundle0036.v0,pk288,check288⟩

private noncomputable def pk289 : Packet EdenMoment.prices 289 Bundle0036.v1 :=
  witness% EdenMoment.prices 289 Zone36.valid1 Bundle0036.v1
private theorem check289 : test 289 Bundle0036.v1 (EdenMoment.prices 289) pk289.result = true := by decide +kernel
theorem ok289 : Done EdenMoment.prices 289 := ⟨Bundle0036.v1,pk289,check289⟩

private noncomputable def pk290 : Packet EdenMoment.prices 290 Bundle0036.v2 :=
  witness% EdenMoment.prices 290 Zone36.valid2 Bundle0036.v2
private theorem check290 : test 290 Bundle0036.v2 (EdenMoment.prices 290) pk290.result = true := by decide +kernel
theorem ok290 : Done EdenMoment.prices 290 := ⟨Bundle0036.v2,pk290,check290⟩

private noncomputable def pk291 : Packet EdenMoment.prices 291 Bundle0036.v3 :=
  witness% EdenMoment.prices 291 Zone36.valid3 Bundle0036.v3
private theorem check291 : test 291 Bundle0036.v3 (EdenMoment.prices 291) pk291.result = true := by decide +kernel
theorem ok291 : Done EdenMoment.prices 291 := ⟨Bundle0036.v3,pk291,check291⟩
theorem ready : Complete prices 288 292 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok288) (EdenMoment.single ok289)) (EdenMoment.merge (EdenMoment.single ok290) (EdenMoment.single ok291)))
end TiltSeg0072
#print axioms TiltSeg0072.ready
