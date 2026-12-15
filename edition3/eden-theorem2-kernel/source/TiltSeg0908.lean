import TiltDB
import TiltImport
import Zone0454
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0908

private noncomputable def pk3632 : Packet EdenMoment.prices 3632 Bundle0454.v0 :=
  witness% EdenMoment.prices 3632 Zone454.valid0 Bundle0454.v0
private theorem check3632 : test 3632 Bundle0454.v0 (EdenMoment.prices 3632) pk3632.result = true := by decide +kernel
theorem ok3632 : Done EdenMoment.prices 3632 := ⟨Bundle0454.v0,pk3632,check3632⟩

private noncomputable def pk3633 : Packet EdenMoment.prices 3633 Bundle0454.v1 :=
  witness% EdenMoment.prices 3633 Zone454.valid1 Bundle0454.v1
private theorem check3633 : test 3633 Bundle0454.v1 (EdenMoment.prices 3633) pk3633.result = true := by decide +kernel
theorem ok3633 : Done EdenMoment.prices 3633 := ⟨Bundle0454.v1,pk3633,check3633⟩

private noncomputable def pk3634 : Packet EdenMoment.prices 3634 Bundle0454.v2 :=
  witness% EdenMoment.prices 3634 Zone454.valid2 Bundle0454.v2
private theorem check3634 : test 3634 Bundle0454.v2 (EdenMoment.prices 3634) pk3634.result = true := by decide +kernel
theorem ok3634 : Done EdenMoment.prices 3634 := ⟨Bundle0454.v2,pk3634,check3634⟩

private noncomputable def pk3635 : Packet EdenMoment.prices 3635 Bundle0454.v3 :=
  witness% EdenMoment.prices 3635 Zone454.valid3 Bundle0454.v3
private theorem check3635 : test 3635 Bundle0454.v3 (EdenMoment.prices 3635) pk3635.result = true := by decide +kernel
theorem ok3635 : Done EdenMoment.prices 3635 := ⟨Bundle0454.v3,pk3635,check3635⟩
theorem ready : Complete prices 3632 3636 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3632) (EdenMoment.single ok3633)) (EdenMoment.merge (EdenMoment.single ok3634) (EdenMoment.single ok3635)))
end TiltSeg0908
#print axioms TiltSeg0908.ready
