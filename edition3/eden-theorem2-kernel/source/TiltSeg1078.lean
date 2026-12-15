import TiltDB
import TiltImport
import Zone0539
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1078

private noncomputable def pk4312 : Packet EdenMoment.prices 4312 Bundle0539.v0 :=
  witness% EdenMoment.prices 4312 Zone539.valid0 Bundle0539.v0
private theorem check4312 : test 4312 Bundle0539.v0 (EdenMoment.prices 4312) pk4312.result = true := by decide +kernel
theorem ok4312 : Done EdenMoment.prices 4312 := ⟨Bundle0539.v0,pk4312,check4312⟩

private noncomputable def pk4313 : Packet EdenMoment.prices 4313 Bundle0539.v1 :=
  witness% EdenMoment.prices 4313 Zone539.valid1 Bundle0539.v1
private theorem check4313 : test 4313 Bundle0539.v1 (EdenMoment.prices 4313) pk4313.result = true := by decide +kernel
theorem ok4313 : Done EdenMoment.prices 4313 := ⟨Bundle0539.v1,pk4313,check4313⟩

private noncomputable def pk4314 : Packet EdenMoment.prices 4314 Bundle0539.v2 :=
  witness% EdenMoment.prices 4314 Zone539.valid2 Bundle0539.v2
private theorem check4314 : test 4314 Bundle0539.v2 (EdenMoment.prices 4314) pk4314.result = true := by decide +kernel
theorem ok4314 : Done EdenMoment.prices 4314 := ⟨Bundle0539.v2,pk4314,check4314⟩

private noncomputable def pk4315 : Packet EdenMoment.prices 4315 Bundle0539.v3 :=
  witness% EdenMoment.prices 4315 Zone539.valid3 Bundle0539.v3
private theorem check4315 : test 4315 Bundle0539.v3 (EdenMoment.prices 4315) pk4315.result = true := by decide +kernel
theorem ok4315 : Done EdenMoment.prices 4315 := ⟨Bundle0539.v3,pk4315,check4315⟩
theorem ready : Complete prices 4312 4316 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4312) (EdenMoment.single ok4313)) (EdenMoment.merge (EdenMoment.single ok4314) (EdenMoment.single ok4315)))
end TiltSeg1078
#print axioms TiltSeg1078.ready
