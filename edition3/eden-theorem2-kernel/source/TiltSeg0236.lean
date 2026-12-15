import TiltDB
import TiltImport
import Zone0118
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0236

private noncomputable def pk944 : Packet EdenMoment.prices 944 Bundle0118.v0 :=
  witness% EdenMoment.prices 944 Zone118.valid0 Bundle0118.v0
private theorem check944 : test 944 Bundle0118.v0 (EdenMoment.prices 944) pk944.result = true := by decide +kernel
theorem ok944 : Done EdenMoment.prices 944 := ⟨Bundle0118.v0,pk944,check944⟩

private noncomputable def pk945 : Packet EdenMoment.prices 945 Bundle0118.v1 :=
  witness% EdenMoment.prices 945 Zone118.valid1 Bundle0118.v1
private theorem check945 : test 945 Bundle0118.v1 (EdenMoment.prices 945) pk945.result = true := by decide +kernel
theorem ok945 : Done EdenMoment.prices 945 := ⟨Bundle0118.v1,pk945,check945⟩

private noncomputable def pk946 : Packet EdenMoment.prices 946 Bundle0118.v2 :=
  witness% EdenMoment.prices 946 Zone118.valid2 Bundle0118.v2
private theorem check946 : test 946 Bundle0118.v2 (EdenMoment.prices 946) pk946.result = true := by decide +kernel
theorem ok946 : Done EdenMoment.prices 946 := ⟨Bundle0118.v2,pk946,check946⟩

private noncomputable def pk947 : Packet EdenMoment.prices 947 Bundle0118.v3 :=
  witness% EdenMoment.prices 947 Zone118.valid3 Bundle0118.v3
private theorem check947 : test 947 Bundle0118.v3 (EdenMoment.prices 947) pk947.result = true := by decide +kernel
theorem ok947 : Done EdenMoment.prices 947 := ⟨Bundle0118.v3,pk947,check947⟩
theorem ready : Complete prices 944 948 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok944) (EdenMoment.single ok945)) (EdenMoment.merge (EdenMoment.single ok946) (EdenMoment.single ok947)))
end TiltSeg0236
#print axioms TiltSeg0236.ready
