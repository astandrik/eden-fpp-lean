import TiltDB
import TiltImport
import Zone0493
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0986

private noncomputable def pk3944 : Packet EdenMoment.prices 3944 Bundle0493.v0 :=
  witness% EdenMoment.prices 3944 Zone493.valid0 Bundle0493.v0
private theorem check3944 : test 3944 Bundle0493.v0 (EdenMoment.prices 3944) pk3944.result = true := by decide +kernel
theorem ok3944 : Done EdenMoment.prices 3944 := ⟨Bundle0493.v0,pk3944,check3944⟩

private noncomputable def pk3945 : Packet EdenMoment.prices 3945 Bundle0493.v1 :=
  witness% EdenMoment.prices 3945 Zone493.valid1 Bundle0493.v1
private theorem check3945 : test 3945 Bundle0493.v1 (EdenMoment.prices 3945) pk3945.result = true := by decide +kernel
theorem ok3945 : Done EdenMoment.prices 3945 := ⟨Bundle0493.v1,pk3945,check3945⟩

private noncomputable def pk3946 : Packet EdenMoment.prices 3946 Bundle0493.v2 :=
  witness% EdenMoment.prices 3946 Zone493.valid2 Bundle0493.v2
private theorem check3946 : test 3946 Bundle0493.v2 (EdenMoment.prices 3946) pk3946.result = true := by decide +kernel
theorem ok3946 : Done EdenMoment.prices 3946 := ⟨Bundle0493.v2,pk3946,check3946⟩

private noncomputable def pk3947 : Packet EdenMoment.prices 3947 Bundle0493.v3 :=
  witness% EdenMoment.prices 3947 Zone493.valid3 Bundle0493.v3
private theorem check3947 : test 3947 Bundle0493.v3 (EdenMoment.prices 3947) pk3947.result = true := by decide +kernel
theorem ok3947 : Done EdenMoment.prices 3947 := ⟨Bundle0493.v3,pk3947,check3947⟩
theorem ready : Complete prices 3944 3948 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3944) (EdenMoment.single ok3945)) (EdenMoment.merge (EdenMoment.single ok3946) (EdenMoment.single ok3947)))
end TiltSeg0986
#print axioms TiltSeg0986.ready
