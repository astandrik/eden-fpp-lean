import TiltDB
import TiltImport
import Zone0443
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0886

private noncomputable def pk3544 : Packet EdenMoment.prices 3544 Bundle0443.v0 :=
  witness% EdenMoment.prices 3544 Zone443.valid0 Bundle0443.v0
private theorem check3544 : test 3544 Bundle0443.v0 (EdenMoment.prices 3544) pk3544.result = true := by decide +kernel
theorem ok3544 : Done EdenMoment.prices 3544 := ⟨Bundle0443.v0,pk3544,check3544⟩

private noncomputable def pk3545 : Packet EdenMoment.prices 3545 Bundle0443.v1 :=
  witness% EdenMoment.prices 3545 Zone443.valid1 Bundle0443.v1
private theorem check3545 : test 3545 Bundle0443.v1 (EdenMoment.prices 3545) pk3545.result = true := by decide +kernel
theorem ok3545 : Done EdenMoment.prices 3545 := ⟨Bundle0443.v1,pk3545,check3545⟩

private noncomputable def pk3546 : Packet EdenMoment.prices 3546 Bundle0443.v2 :=
  witness% EdenMoment.prices 3546 Zone443.valid2 Bundle0443.v2
private theorem check3546 : test 3546 Bundle0443.v2 (EdenMoment.prices 3546) pk3546.result = true := by decide +kernel
theorem ok3546 : Done EdenMoment.prices 3546 := ⟨Bundle0443.v2,pk3546,check3546⟩

private noncomputable def pk3547 : Packet EdenMoment.prices 3547 Bundle0443.v3 :=
  witness% EdenMoment.prices 3547 Zone443.valid3 Bundle0443.v3
private theorem check3547 : test 3547 Bundle0443.v3 (EdenMoment.prices 3547) pk3547.result = true := by decide +kernel
theorem ok3547 : Done EdenMoment.prices 3547 := ⟨Bundle0443.v3,pk3547,check3547⟩
theorem ready : Complete prices 3544 3548 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3544) (EdenMoment.single ok3545)) (EdenMoment.merge (EdenMoment.single ok3546) (EdenMoment.single ok3547)))
end TiltSeg0886
#print axioms TiltSeg0886.ready
