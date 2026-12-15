import TiltDB
import TiltImport
import Zone0756
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1512

private noncomputable def pk6048 : Packet EdenMoment.prices 6048 Bundle0756.v0 :=
  witness% EdenMoment.prices 6048 Zone756.valid0 Bundle0756.v0
private theorem check6048 : test 6048 Bundle0756.v0 (EdenMoment.prices 6048) pk6048.result = true := by decide +kernel
theorem ok6048 : Done EdenMoment.prices 6048 := ⟨Bundle0756.v0,pk6048,check6048⟩

private noncomputable def pk6049 : Packet EdenMoment.prices 6049 Bundle0756.v1 :=
  witness% EdenMoment.prices 6049 Zone756.valid1 Bundle0756.v1
private theorem check6049 : test 6049 Bundle0756.v1 (EdenMoment.prices 6049) pk6049.result = true := by decide +kernel
theorem ok6049 : Done EdenMoment.prices 6049 := ⟨Bundle0756.v1,pk6049,check6049⟩

private noncomputable def pk6050 : Packet EdenMoment.prices 6050 Bundle0756.v2 :=
  witness% EdenMoment.prices 6050 Zone756.valid2 Bundle0756.v2
private theorem check6050 : test 6050 Bundle0756.v2 (EdenMoment.prices 6050) pk6050.result = true := by decide +kernel
theorem ok6050 : Done EdenMoment.prices 6050 := ⟨Bundle0756.v2,pk6050,check6050⟩

private noncomputable def pk6051 : Packet EdenMoment.prices 6051 Bundle0756.v3 :=
  witness% EdenMoment.prices 6051 Zone756.valid3 Bundle0756.v3
private theorem check6051 : test 6051 Bundle0756.v3 (EdenMoment.prices 6051) pk6051.result = true := by decide +kernel
theorem ok6051 : Done EdenMoment.prices 6051 := ⟨Bundle0756.v3,pk6051,check6051⟩
theorem ready : Complete prices 6048 6052 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6048) (EdenMoment.single ok6049)) (EdenMoment.merge (EdenMoment.single ok6050) (EdenMoment.single ok6051)))
end TiltSeg1512
#print axioms TiltSeg1512.ready
