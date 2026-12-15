import TiltDB
import TiltImport
import Zone0777
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1554

private noncomputable def pk6216 : Packet EdenMoment.prices 6216 Bundle0777.v0 :=
  witness% EdenMoment.prices 6216 Zone777.valid0 Bundle0777.v0
private theorem check6216 : test 6216 Bundle0777.v0 (EdenMoment.prices 6216) pk6216.result = true := by decide +kernel
theorem ok6216 : Done EdenMoment.prices 6216 := ⟨Bundle0777.v0,pk6216,check6216⟩

private noncomputable def pk6217 : Packet EdenMoment.prices 6217 Bundle0777.v1 :=
  witness% EdenMoment.prices 6217 Zone777.valid1 Bundle0777.v1
private theorem check6217 : test 6217 Bundle0777.v1 (EdenMoment.prices 6217) pk6217.result = true := by decide +kernel
theorem ok6217 : Done EdenMoment.prices 6217 := ⟨Bundle0777.v1,pk6217,check6217⟩

private noncomputable def pk6218 : Packet EdenMoment.prices 6218 Bundle0777.v2 :=
  witness% EdenMoment.prices 6218 Zone777.valid2 Bundle0777.v2
private theorem check6218 : test 6218 Bundle0777.v2 (EdenMoment.prices 6218) pk6218.result = true := by decide +kernel
theorem ok6218 : Done EdenMoment.prices 6218 := ⟨Bundle0777.v2,pk6218,check6218⟩

private noncomputable def pk6219 : Packet EdenMoment.prices 6219 Bundle0777.v3 :=
  witness% EdenMoment.prices 6219 Zone777.valid3 Bundle0777.v3
private theorem check6219 : test 6219 Bundle0777.v3 (EdenMoment.prices 6219) pk6219.result = true := by decide +kernel
theorem ok6219 : Done EdenMoment.prices 6219 := ⟨Bundle0777.v3,pk6219,check6219⟩
theorem ready : Complete prices 6216 6220 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6216) (EdenMoment.single ok6217)) (EdenMoment.merge (EdenMoment.single ok6218) (EdenMoment.single ok6219)))
end TiltSeg1554
#print axioms TiltSeg1554.ready
