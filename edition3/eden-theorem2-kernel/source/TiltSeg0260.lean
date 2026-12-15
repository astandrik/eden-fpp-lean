import TiltDB
import TiltImport
import Zone0130
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0260

private noncomputable def pk1040 : Packet EdenMoment.prices 1040 Bundle0130.v0 :=
  witness% EdenMoment.prices 1040 Zone130.valid0 Bundle0130.v0
private theorem check1040 : test 1040 Bundle0130.v0 (EdenMoment.prices 1040) pk1040.result = true := by decide +kernel
theorem ok1040 : Done EdenMoment.prices 1040 := ⟨Bundle0130.v0,pk1040,check1040⟩

private noncomputable def pk1041 : Packet EdenMoment.prices 1041 Bundle0130.v1 :=
  witness% EdenMoment.prices 1041 Zone130.valid1 Bundle0130.v1
private theorem check1041 : test 1041 Bundle0130.v1 (EdenMoment.prices 1041) pk1041.result = true := by decide +kernel
theorem ok1041 : Done EdenMoment.prices 1041 := ⟨Bundle0130.v1,pk1041,check1041⟩

private noncomputable def pk1042 : Packet EdenMoment.prices 1042 Bundle0130.v2 :=
  witness% EdenMoment.prices 1042 Zone130.valid2 Bundle0130.v2
private theorem check1042 : test 1042 Bundle0130.v2 (EdenMoment.prices 1042) pk1042.result = true := by decide +kernel
theorem ok1042 : Done EdenMoment.prices 1042 := ⟨Bundle0130.v2,pk1042,check1042⟩

private noncomputable def pk1043 : Packet EdenMoment.prices 1043 Bundle0130.v3 :=
  witness% EdenMoment.prices 1043 Zone130.valid3 Bundle0130.v3
private theorem check1043 : test 1043 Bundle0130.v3 (EdenMoment.prices 1043) pk1043.result = true := by decide +kernel
theorem ok1043 : Done EdenMoment.prices 1043 := ⟨Bundle0130.v3,pk1043,check1043⟩
theorem ready : Complete prices 1040 1044 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1040) (EdenMoment.single ok1041)) (EdenMoment.merge (EdenMoment.single ok1042) (EdenMoment.single ok1043)))
end TiltSeg0260
#print axioms TiltSeg0260.ready
