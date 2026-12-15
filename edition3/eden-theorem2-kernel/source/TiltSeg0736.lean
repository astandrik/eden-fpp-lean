import TiltDB
import TiltImport
import Zone0368
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0736

private noncomputable def pk2944 : Packet EdenMoment.prices 2944 Bundle0368.v0 :=
  witness% EdenMoment.prices 2944 Zone368.valid0 Bundle0368.v0
private theorem check2944 : test 2944 Bundle0368.v0 (EdenMoment.prices 2944) pk2944.result = true := by decide +kernel
theorem ok2944 : Done EdenMoment.prices 2944 := ⟨Bundle0368.v0,pk2944,check2944⟩

private noncomputable def pk2945 : Packet EdenMoment.prices 2945 Bundle0368.v1 :=
  witness% EdenMoment.prices 2945 Zone368.valid1 Bundle0368.v1
private theorem check2945 : test 2945 Bundle0368.v1 (EdenMoment.prices 2945) pk2945.result = true := by decide +kernel
theorem ok2945 : Done EdenMoment.prices 2945 := ⟨Bundle0368.v1,pk2945,check2945⟩

private noncomputable def pk2946 : Packet EdenMoment.prices 2946 Bundle0368.v2 :=
  witness% EdenMoment.prices 2946 Zone368.valid2 Bundle0368.v2
private theorem check2946 : test 2946 Bundle0368.v2 (EdenMoment.prices 2946) pk2946.result = true := by decide +kernel
theorem ok2946 : Done EdenMoment.prices 2946 := ⟨Bundle0368.v2,pk2946,check2946⟩

private noncomputable def pk2947 : Packet EdenMoment.prices 2947 Bundle0368.v3 :=
  witness% EdenMoment.prices 2947 Zone368.valid3 Bundle0368.v3
private theorem check2947 : test 2947 Bundle0368.v3 (EdenMoment.prices 2947) pk2947.result = true := by decide +kernel
theorem ok2947 : Done EdenMoment.prices 2947 := ⟨Bundle0368.v3,pk2947,check2947⟩
theorem ready : Complete prices 2944 2948 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2944) (EdenMoment.single ok2945)) (EdenMoment.merge (EdenMoment.single ok2946) (EdenMoment.single ok2947)))
end TiltSeg0736
#print axioms TiltSeg0736.ready
