import TiltDB
import TiltImport
import Zone0137
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0274

private noncomputable def pk1096 : Packet EdenMoment.prices 1096 Bundle0137.v0 :=
  witness% EdenMoment.prices 1096 Zone137.valid0 Bundle0137.v0
private theorem check1096 : test 1096 Bundle0137.v0 (EdenMoment.prices 1096) pk1096.result = true := by decide +kernel
theorem ok1096 : Done EdenMoment.prices 1096 := ⟨Bundle0137.v0,pk1096,check1096⟩

private noncomputable def pk1097 : Packet EdenMoment.prices 1097 Bundle0137.v1 :=
  witness% EdenMoment.prices 1097 Zone137.valid1 Bundle0137.v1
private theorem check1097 : test 1097 Bundle0137.v1 (EdenMoment.prices 1097) pk1097.result = true := by decide +kernel
theorem ok1097 : Done EdenMoment.prices 1097 := ⟨Bundle0137.v1,pk1097,check1097⟩

private noncomputable def pk1098 : Packet EdenMoment.prices 1098 Bundle0137.v2 :=
  witness% EdenMoment.prices 1098 Zone137.valid2 Bundle0137.v2
private theorem check1098 : test 1098 Bundle0137.v2 (EdenMoment.prices 1098) pk1098.result = true := by decide +kernel
theorem ok1098 : Done EdenMoment.prices 1098 := ⟨Bundle0137.v2,pk1098,check1098⟩

private noncomputable def pk1099 : Packet EdenMoment.prices 1099 Bundle0137.v3 :=
  witness% EdenMoment.prices 1099 Zone137.valid3 Bundle0137.v3
private theorem check1099 : test 1099 Bundle0137.v3 (EdenMoment.prices 1099) pk1099.result = true := by decide +kernel
theorem ok1099 : Done EdenMoment.prices 1099 := ⟨Bundle0137.v3,pk1099,check1099⟩
theorem ready : Complete prices 1096 1100 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1096) (EdenMoment.single ok1097)) (EdenMoment.merge (EdenMoment.single ok1098) (EdenMoment.single ok1099)))
end TiltSeg0274
#print axioms TiltSeg0274.ready
