import TiltDB
import TiltImport
import Zone0743
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1486

private noncomputable def pk5944 : Packet EdenMoment.prices 5944 Bundle0743.v0 :=
  witness% EdenMoment.prices 5944 Zone743.valid0 Bundle0743.v0
private theorem check5944 : test 5944 Bundle0743.v0 (EdenMoment.prices 5944) pk5944.result = true := by decide +kernel
theorem ok5944 : Done EdenMoment.prices 5944 := ⟨Bundle0743.v0,pk5944,check5944⟩

private noncomputable def pk5945 : Packet EdenMoment.prices 5945 Bundle0743.v1 :=
  witness% EdenMoment.prices 5945 Zone743.valid1 Bundle0743.v1
private theorem check5945 : test 5945 Bundle0743.v1 (EdenMoment.prices 5945) pk5945.result = true := by decide +kernel
theorem ok5945 : Done EdenMoment.prices 5945 := ⟨Bundle0743.v1,pk5945,check5945⟩

private noncomputable def pk5946 : Packet EdenMoment.prices 5946 Bundle0743.v2 :=
  witness% EdenMoment.prices 5946 Zone743.valid2 Bundle0743.v2
private theorem check5946 : test 5946 Bundle0743.v2 (EdenMoment.prices 5946) pk5946.result = true := by decide +kernel
theorem ok5946 : Done EdenMoment.prices 5946 := ⟨Bundle0743.v2,pk5946,check5946⟩

private noncomputable def pk5947 : Packet EdenMoment.prices 5947 Bundle0743.v3 :=
  witness% EdenMoment.prices 5947 Zone743.valid3 Bundle0743.v3
private theorem check5947 : test 5947 Bundle0743.v3 (EdenMoment.prices 5947) pk5947.result = true := by decide +kernel
theorem ok5947 : Done EdenMoment.prices 5947 := ⟨Bundle0743.v3,pk5947,check5947⟩
theorem ready : Complete prices 5944 5948 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5944) (EdenMoment.single ok5945)) (EdenMoment.merge (EdenMoment.single ok5946) (EdenMoment.single ok5947)))
end TiltSeg1486
#print axioms TiltSeg1486.ready
