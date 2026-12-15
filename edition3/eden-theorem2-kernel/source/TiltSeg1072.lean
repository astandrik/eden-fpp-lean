import TiltDB
import TiltImport
import Zone0536
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1072

private noncomputable def pk4288 : Packet EdenMoment.prices 4288 Bundle0536.v0 :=
  witness% EdenMoment.prices 4288 Zone536.valid0 Bundle0536.v0
private theorem check4288 : test 4288 Bundle0536.v0 (EdenMoment.prices 4288) pk4288.result = true := by decide +kernel
theorem ok4288 : Done EdenMoment.prices 4288 := ⟨Bundle0536.v0,pk4288,check4288⟩

private noncomputable def pk4289 : Packet EdenMoment.prices 4289 Bundle0536.v1 :=
  witness% EdenMoment.prices 4289 Zone536.valid1 Bundle0536.v1
private theorem check4289 : test 4289 Bundle0536.v1 (EdenMoment.prices 4289) pk4289.result = true := by decide +kernel
theorem ok4289 : Done EdenMoment.prices 4289 := ⟨Bundle0536.v1,pk4289,check4289⟩

private noncomputable def pk4290 : Packet EdenMoment.prices 4290 Bundle0536.v2 :=
  witness% EdenMoment.prices 4290 Zone536.valid2 Bundle0536.v2
private theorem check4290 : test 4290 Bundle0536.v2 (EdenMoment.prices 4290) pk4290.result = true := by decide +kernel
theorem ok4290 : Done EdenMoment.prices 4290 := ⟨Bundle0536.v2,pk4290,check4290⟩

private noncomputable def pk4291 : Packet EdenMoment.prices 4291 Bundle0536.v3 :=
  witness% EdenMoment.prices 4291 Zone536.valid3 Bundle0536.v3
private theorem check4291 : test 4291 Bundle0536.v3 (EdenMoment.prices 4291) pk4291.result = true := by decide +kernel
theorem ok4291 : Done EdenMoment.prices 4291 := ⟨Bundle0536.v3,pk4291,check4291⟩
theorem ready : Complete prices 4288 4292 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4288) (EdenMoment.single ok4289)) (EdenMoment.merge (EdenMoment.single ok4290) (EdenMoment.single ok4291)))
end TiltSeg1072
#print axioms TiltSeg1072.ready
