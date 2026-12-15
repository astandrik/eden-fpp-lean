import TiltDB
import TiltImport
import Zone0465
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0930

private noncomputable def pk3720 : Packet EdenMoment.prices 3720 Bundle0465.v0 :=
  witness% EdenMoment.prices 3720 Zone465.valid0 Bundle0465.v0
private theorem check3720 : test 3720 Bundle0465.v0 (EdenMoment.prices 3720) pk3720.result = true := by decide +kernel
theorem ok3720 : Done EdenMoment.prices 3720 := ⟨Bundle0465.v0,pk3720,check3720⟩

private noncomputable def pk3721 : Packet EdenMoment.prices 3721 Bundle0465.v1 :=
  witness% EdenMoment.prices 3721 Zone465.valid1 Bundle0465.v1
private theorem check3721 : test 3721 Bundle0465.v1 (EdenMoment.prices 3721) pk3721.result = true := by decide +kernel
theorem ok3721 : Done EdenMoment.prices 3721 := ⟨Bundle0465.v1,pk3721,check3721⟩

private noncomputable def pk3722 : Packet EdenMoment.prices 3722 Bundle0465.v2 :=
  witness% EdenMoment.prices 3722 Zone465.valid2 Bundle0465.v2
private theorem check3722 : test 3722 Bundle0465.v2 (EdenMoment.prices 3722) pk3722.result = true := by decide +kernel
theorem ok3722 : Done EdenMoment.prices 3722 := ⟨Bundle0465.v2,pk3722,check3722⟩

private noncomputable def pk3723 : Packet EdenMoment.prices 3723 Bundle0465.v3 :=
  witness% EdenMoment.prices 3723 Zone465.valid3 Bundle0465.v3
private theorem check3723 : test 3723 Bundle0465.v3 (EdenMoment.prices 3723) pk3723.result = true := by decide +kernel
theorem ok3723 : Done EdenMoment.prices 3723 := ⟨Bundle0465.v3,pk3723,check3723⟩
theorem ready : Complete prices 3720 3724 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3720) (EdenMoment.single ok3721)) (EdenMoment.merge (EdenMoment.single ok3722) (EdenMoment.single ok3723)))
end TiltSeg0930
#print axioms TiltSeg0930.ready
