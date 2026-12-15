import TiltDB
import TiltImport
import Zone0618
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1236

private noncomputable def pk4944 : Packet EdenMoment.prices 4944 Bundle0618.v0 :=
  witness% EdenMoment.prices 4944 Zone618.valid0 Bundle0618.v0
private theorem check4944 : test 4944 Bundle0618.v0 (EdenMoment.prices 4944) pk4944.result = true := by decide +kernel
theorem ok4944 : Done EdenMoment.prices 4944 := ⟨Bundle0618.v0,pk4944,check4944⟩

private noncomputable def pk4945 : Packet EdenMoment.prices 4945 Bundle0618.v1 :=
  witness% EdenMoment.prices 4945 Zone618.valid1 Bundle0618.v1
private theorem check4945 : test 4945 Bundle0618.v1 (EdenMoment.prices 4945) pk4945.result = true := by decide +kernel
theorem ok4945 : Done EdenMoment.prices 4945 := ⟨Bundle0618.v1,pk4945,check4945⟩

private noncomputable def pk4946 : Packet EdenMoment.prices 4946 Bundle0618.v2 :=
  witness% EdenMoment.prices 4946 Zone618.valid2 Bundle0618.v2
private theorem check4946 : test 4946 Bundle0618.v2 (EdenMoment.prices 4946) pk4946.result = true := by decide +kernel
theorem ok4946 : Done EdenMoment.prices 4946 := ⟨Bundle0618.v2,pk4946,check4946⟩

private noncomputable def pk4947 : Packet EdenMoment.prices 4947 Bundle0618.v3 :=
  witness% EdenMoment.prices 4947 Zone618.valid3 Bundle0618.v3
private theorem check4947 : test 4947 Bundle0618.v3 (EdenMoment.prices 4947) pk4947.result = true := by decide +kernel
theorem ok4947 : Done EdenMoment.prices 4947 := ⟨Bundle0618.v3,pk4947,check4947⟩
theorem ready : Complete prices 4944 4948 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4944) (EdenMoment.single ok4945)) (EdenMoment.merge (EdenMoment.single ok4946) (EdenMoment.single ok4947)))
end TiltSeg1236
#print axioms TiltSeg1236.ready
