import TiltDB
import TiltImport
import Zone0479
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0958

private noncomputable def pk3832 : Packet EdenMoment.prices 3832 Bundle0479.v0 :=
  witness% EdenMoment.prices 3832 Zone479.valid0 Bundle0479.v0
private theorem check3832 : test 3832 Bundle0479.v0 (EdenMoment.prices 3832) pk3832.result = true := by decide +kernel
theorem ok3832 : Done EdenMoment.prices 3832 := ⟨Bundle0479.v0,pk3832,check3832⟩

private noncomputable def pk3833 : Packet EdenMoment.prices 3833 Bundle0479.v1 :=
  witness% EdenMoment.prices 3833 Zone479.valid1 Bundle0479.v1
private theorem check3833 : test 3833 Bundle0479.v1 (EdenMoment.prices 3833) pk3833.result = true := by decide +kernel
theorem ok3833 : Done EdenMoment.prices 3833 := ⟨Bundle0479.v1,pk3833,check3833⟩

private noncomputable def pk3834 : Packet EdenMoment.prices 3834 Bundle0479.v2 :=
  witness% EdenMoment.prices 3834 Zone479.valid2 Bundle0479.v2
private theorem check3834 : test 3834 Bundle0479.v2 (EdenMoment.prices 3834) pk3834.result = true := by decide +kernel
theorem ok3834 : Done EdenMoment.prices 3834 := ⟨Bundle0479.v2,pk3834,check3834⟩

private noncomputable def pk3835 : Packet EdenMoment.prices 3835 Bundle0479.v3 :=
  witness% EdenMoment.prices 3835 Zone479.valid3 Bundle0479.v3
private theorem check3835 : test 3835 Bundle0479.v3 (EdenMoment.prices 3835) pk3835.result = true := by decide +kernel
theorem ok3835 : Done EdenMoment.prices 3835 := ⟨Bundle0479.v3,pk3835,check3835⟩
theorem ready : Complete prices 3832 3836 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3832) (EdenMoment.single ok3833)) (EdenMoment.merge (EdenMoment.single ok3834) (EdenMoment.single ok3835)))
end TiltSeg0958
#print axioms TiltSeg0958.ready
