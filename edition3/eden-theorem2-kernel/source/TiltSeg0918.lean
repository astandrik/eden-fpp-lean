import TiltDB
import TiltImport
import Zone0459
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0918

private noncomputable def pk3672 : Packet EdenMoment.prices 3672 Bundle0459.v0 :=
  witness% EdenMoment.prices 3672 Zone459.valid0 Bundle0459.v0
private theorem check3672 : test 3672 Bundle0459.v0 (EdenMoment.prices 3672) pk3672.result = true := by decide +kernel
theorem ok3672 : Done EdenMoment.prices 3672 := ⟨Bundle0459.v0,pk3672,check3672⟩

private noncomputable def pk3673 : Packet EdenMoment.prices 3673 Bundle0459.v1 :=
  witness% EdenMoment.prices 3673 Zone459.valid1 Bundle0459.v1
private theorem check3673 : test 3673 Bundle0459.v1 (EdenMoment.prices 3673) pk3673.result = true := by decide +kernel
theorem ok3673 : Done EdenMoment.prices 3673 := ⟨Bundle0459.v1,pk3673,check3673⟩

private noncomputable def pk3674 : Packet EdenMoment.prices 3674 Bundle0459.v2 :=
  witness% EdenMoment.prices 3674 Zone459.valid2 Bundle0459.v2
private theorem check3674 : test 3674 Bundle0459.v2 (EdenMoment.prices 3674) pk3674.result = true := by decide +kernel
theorem ok3674 : Done EdenMoment.prices 3674 := ⟨Bundle0459.v2,pk3674,check3674⟩

private noncomputable def pk3675 : Packet EdenMoment.prices 3675 Bundle0459.v3 :=
  witness% EdenMoment.prices 3675 Zone459.valid3 Bundle0459.v3
private theorem check3675 : test 3675 Bundle0459.v3 (EdenMoment.prices 3675) pk3675.result = true := by decide +kernel
theorem ok3675 : Done EdenMoment.prices 3675 := ⟨Bundle0459.v3,pk3675,check3675⟩
theorem ready : Complete prices 3672 3676 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3672) (EdenMoment.single ok3673)) (EdenMoment.merge (EdenMoment.single ok3674) (EdenMoment.single ok3675)))
end TiltSeg0918
#print axioms TiltSeg0918.ready
