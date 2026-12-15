import TiltDB
import TiltImport
import Zone0136
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0272

private noncomputable def pk1088 : Packet EdenMoment.prices 1088 Bundle0136.v0 :=
  witness% EdenMoment.prices 1088 Zone136.valid0 Bundle0136.v0
private theorem check1088 : test 1088 Bundle0136.v0 (EdenMoment.prices 1088) pk1088.result = true := by decide +kernel
theorem ok1088 : Done EdenMoment.prices 1088 := ⟨Bundle0136.v0,pk1088,check1088⟩

private noncomputable def pk1089 : Packet EdenMoment.prices 1089 Bundle0136.v1 :=
  witness% EdenMoment.prices 1089 Zone136.valid1 Bundle0136.v1
private theorem check1089 : test 1089 Bundle0136.v1 (EdenMoment.prices 1089) pk1089.result = true := by decide +kernel
theorem ok1089 : Done EdenMoment.prices 1089 := ⟨Bundle0136.v1,pk1089,check1089⟩

private noncomputable def pk1090 : Packet EdenMoment.prices 1090 Bundle0136.v2 :=
  witness% EdenMoment.prices 1090 Zone136.valid2 Bundle0136.v2
private theorem check1090 : test 1090 Bundle0136.v2 (EdenMoment.prices 1090) pk1090.result = true := by decide +kernel
theorem ok1090 : Done EdenMoment.prices 1090 := ⟨Bundle0136.v2,pk1090,check1090⟩

private noncomputable def pk1091 : Packet EdenMoment.prices 1091 Bundle0136.v3 :=
  witness% EdenMoment.prices 1091 Zone136.valid3 Bundle0136.v3
private theorem check1091 : test 1091 Bundle0136.v3 (EdenMoment.prices 1091) pk1091.result = true := by decide +kernel
theorem ok1091 : Done EdenMoment.prices 1091 := ⟨Bundle0136.v3,pk1091,check1091⟩
theorem ready : Complete prices 1088 1092 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1088) (EdenMoment.single ok1089)) (EdenMoment.merge (EdenMoment.single ok1090) (EdenMoment.single ok1091)))
end TiltSeg0272
#print axioms TiltSeg0272.ready
