import TiltDB
import TiltImport
import Zone0483
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0966

private noncomputable def pk3864 : Packet EdenMoment.prices 3864 Bundle0483.v0 :=
  witness% EdenMoment.prices 3864 Zone483.valid0 Bundle0483.v0
private theorem check3864 : test 3864 Bundle0483.v0 (EdenMoment.prices 3864) pk3864.result = true := by decide +kernel
theorem ok3864 : Done EdenMoment.prices 3864 := ⟨Bundle0483.v0,pk3864,check3864⟩

private noncomputable def pk3865 : Packet EdenMoment.prices 3865 Bundle0483.v1 :=
  witness% EdenMoment.prices 3865 Zone483.valid1 Bundle0483.v1
private theorem check3865 : test 3865 Bundle0483.v1 (EdenMoment.prices 3865) pk3865.result = true := by decide +kernel
theorem ok3865 : Done EdenMoment.prices 3865 := ⟨Bundle0483.v1,pk3865,check3865⟩

private noncomputable def pk3866 : Packet EdenMoment.prices 3866 Bundle0483.v2 :=
  witness% EdenMoment.prices 3866 Zone483.valid2 Bundle0483.v2
private theorem check3866 : test 3866 Bundle0483.v2 (EdenMoment.prices 3866) pk3866.result = true := by decide +kernel
theorem ok3866 : Done EdenMoment.prices 3866 := ⟨Bundle0483.v2,pk3866,check3866⟩

private noncomputable def pk3867 : Packet EdenMoment.prices 3867 Bundle0483.v3 :=
  witness% EdenMoment.prices 3867 Zone483.valid3 Bundle0483.v3
private theorem check3867 : test 3867 Bundle0483.v3 (EdenMoment.prices 3867) pk3867.result = true := by decide +kernel
theorem ok3867 : Done EdenMoment.prices 3867 := ⟨Bundle0483.v3,pk3867,check3867⟩
theorem ready : Complete prices 3864 3868 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3864) (EdenMoment.single ok3865)) (EdenMoment.merge (EdenMoment.single ok3866) (EdenMoment.single ok3867)))
end TiltSeg0966
#print axioms TiltSeg0966.ready
