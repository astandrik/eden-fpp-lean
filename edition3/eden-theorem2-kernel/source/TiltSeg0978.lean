import TiltDB
import TiltImport
import Zone0489
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0978

private noncomputable def pk3912 : Packet EdenMoment.prices 3912 Bundle0489.v0 :=
  witness% EdenMoment.prices 3912 Zone489.valid0 Bundle0489.v0
private theorem check3912 : test 3912 Bundle0489.v0 (EdenMoment.prices 3912) pk3912.result = true := by decide +kernel
theorem ok3912 : Done EdenMoment.prices 3912 := ⟨Bundle0489.v0,pk3912,check3912⟩

private noncomputable def pk3913 : Packet EdenMoment.prices 3913 Bundle0489.v1 :=
  witness% EdenMoment.prices 3913 Zone489.valid1 Bundle0489.v1
private theorem check3913 : test 3913 Bundle0489.v1 (EdenMoment.prices 3913) pk3913.result = true := by decide +kernel
theorem ok3913 : Done EdenMoment.prices 3913 := ⟨Bundle0489.v1,pk3913,check3913⟩

private noncomputable def pk3914 : Packet EdenMoment.prices 3914 Bundle0489.v2 :=
  witness% EdenMoment.prices 3914 Zone489.valid2 Bundle0489.v2
private theorem check3914 : test 3914 Bundle0489.v2 (EdenMoment.prices 3914) pk3914.result = true := by decide +kernel
theorem ok3914 : Done EdenMoment.prices 3914 := ⟨Bundle0489.v2,pk3914,check3914⟩

private noncomputable def pk3915 : Packet EdenMoment.prices 3915 Bundle0489.v3 :=
  witness% EdenMoment.prices 3915 Zone489.valid3 Bundle0489.v3
private theorem check3915 : test 3915 Bundle0489.v3 (EdenMoment.prices 3915) pk3915.result = true := by decide +kernel
theorem ok3915 : Done EdenMoment.prices 3915 := ⟨Bundle0489.v3,pk3915,check3915⟩
theorem ready : Complete prices 3912 3916 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3912) (EdenMoment.single ok3913)) (EdenMoment.merge (EdenMoment.single ok3914) (EdenMoment.single ok3915)))
end TiltSeg0978
#print axioms TiltSeg0978.ready
