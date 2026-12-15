import TiltDB
import TiltImport
import Zone0133
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0267

private noncomputable def pk1068 : Packet EdenMoment.prices 1068 Bundle0133.v4 :=
  witness% EdenMoment.prices 1068 Zone133.valid4 Bundle0133.v4
private theorem check1068 : test 1068 Bundle0133.v4 (EdenMoment.prices 1068) pk1068.result = true := by decide +kernel
theorem ok1068 : Done EdenMoment.prices 1068 := ⟨Bundle0133.v4,pk1068,check1068⟩

private noncomputable def pk1069 : Packet EdenMoment.prices 1069 Bundle0133.v5 :=
  witness% EdenMoment.prices 1069 Zone133.valid5 Bundle0133.v5
private theorem check1069 : test 1069 Bundle0133.v5 (EdenMoment.prices 1069) pk1069.result = true := by decide +kernel
theorem ok1069 : Done EdenMoment.prices 1069 := ⟨Bundle0133.v5,pk1069,check1069⟩

private noncomputable def pk1070 : Packet EdenMoment.prices 1070 Bundle0133.v6 :=
  witness% EdenMoment.prices 1070 Zone133.valid6 Bundle0133.v6
private theorem check1070 : test 1070 Bundle0133.v6 (EdenMoment.prices 1070) pk1070.result = true := by decide +kernel
theorem ok1070 : Done EdenMoment.prices 1070 := ⟨Bundle0133.v6,pk1070,check1070⟩

private noncomputable def pk1071 : Packet EdenMoment.prices 1071 Bundle0133.v7 :=
  witness% EdenMoment.prices 1071 Zone133.valid7 Bundle0133.v7
private theorem check1071 : test 1071 Bundle0133.v7 (EdenMoment.prices 1071) pk1071.result = true := by decide +kernel
theorem ok1071 : Done EdenMoment.prices 1071 := ⟨Bundle0133.v7,pk1071,check1071⟩
theorem ready : Complete prices 1068 1072 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1068) (EdenMoment.single ok1069)) (EdenMoment.merge (EdenMoment.single ok1070) (EdenMoment.single ok1071)))
end TiltSeg0267
#print axioms TiltSeg0267.ready
