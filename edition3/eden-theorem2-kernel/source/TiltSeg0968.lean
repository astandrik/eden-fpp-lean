import TiltDB
import TiltImport
import Zone0484
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0968

private noncomputable def pk3872 : Packet EdenMoment.prices 3872 Bundle0484.v0 :=
  witness% EdenMoment.prices 3872 Zone484.valid0 Bundle0484.v0
private theorem check3872 : test 3872 Bundle0484.v0 (EdenMoment.prices 3872) pk3872.result = true := by decide +kernel
theorem ok3872 : Done EdenMoment.prices 3872 := ⟨Bundle0484.v0,pk3872,check3872⟩

private noncomputable def pk3873 : Packet EdenMoment.prices 3873 Bundle0484.v1 :=
  witness% EdenMoment.prices 3873 Zone484.valid1 Bundle0484.v1
private theorem check3873 : test 3873 Bundle0484.v1 (EdenMoment.prices 3873) pk3873.result = true := by decide +kernel
theorem ok3873 : Done EdenMoment.prices 3873 := ⟨Bundle0484.v1,pk3873,check3873⟩

private noncomputable def pk3874 : Packet EdenMoment.prices 3874 Bundle0484.v2 :=
  witness% EdenMoment.prices 3874 Zone484.valid2 Bundle0484.v2
private theorem check3874 : test 3874 Bundle0484.v2 (EdenMoment.prices 3874) pk3874.result = true := by decide +kernel
theorem ok3874 : Done EdenMoment.prices 3874 := ⟨Bundle0484.v2,pk3874,check3874⟩

private noncomputable def pk3875 : Packet EdenMoment.prices 3875 Bundle0484.v3 :=
  witness% EdenMoment.prices 3875 Zone484.valid3 Bundle0484.v3
private theorem check3875 : test 3875 Bundle0484.v3 (EdenMoment.prices 3875) pk3875.result = true := by decide +kernel
theorem ok3875 : Done EdenMoment.prices 3875 := ⟨Bundle0484.v3,pk3875,check3875⟩
theorem ready : Complete prices 3872 3876 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3872) (EdenMoment.single ok3873)) (EdenMoment.merge (EdenMoment.single ok3874) (EdenMoment.single ok3875)))
end TiltSeg0968
#print axioms TiltSeg0968.ready
