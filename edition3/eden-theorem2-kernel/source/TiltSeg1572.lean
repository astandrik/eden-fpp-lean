import TiltDB
import TiltImport
import Zone0786
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1572

private noncomputable def pk6288 : Packet EdenMoment.prices 6288 Bundle0786.v0 :=
  witness% EdenMoment.prices 6288 Zone786.valid0 Bundle0786.v0
private theorem check6288 : test 6288 Bundle0786.v0 (EdenMoment.prices 6288) pk6288.result = true := by decide +kernel
theorem ok6288 : Done EdenMoment.prices 6288 := ⟨Bundle0786.v0,pk6288,check6288⟩

private noncomputable def pk6289 : Packet EdenMoment.prices 6289 Bundle0786.v1 :=
  witness% EdenMoment.prices 6289 Zone786.valid1 Bundle0786.v1
private theorem check6289 : test 6289 Bundle0786.v1 (EdenMoment.prices 6289) pk6289.result = true := by decide +kernel
theorem ok6289 : Done EdenMoment.prices 6289 := ⟨Bundle0786.v1,pk6289,check6289⟩

private noncomputable def pk6290 : Packet EdenMoment.prices 6290 Bundle0786.v2 :=
  witness% EdenMoment.prices 6290 Zone786.valid2 Bundle0786.v2
private theorem check6290 : test 6290 Bundle0786.v2 (EdenMoment.prices 6290) pk6290.result = true := by decide +kernel
theorem ok6290 : Done EdenMoment.prices 6290 := ⟨Bundle0786.v2,pk6290,check6290⟩

private noncomputable def pk6291 : Packet EdenMoment.prices 6291 Bundle0786.v3 :=
  witness% EdenMoment.prices 6291 Zone786.valid3 Bundle0786.v3
private theorem check6291 : test 6291 Bundle0786.v3 (EdenMoment.prices 6291) pk6291.result = true := by decide +kernel
theorem ok6291 : Done EdenMoment.prices 6291 := ⟨Bundle0786.v3,pk6291,check6291⟩
theorem ready : Complete prices 6288 6292 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6288) (EdenMoment.single ok6289)) (EdenMoment.merge (EdenMoment.single ok6290) (EdenMoment.single ok6291)))
end TiltSeg1572
#print axioms TiltSeg1572.ready
