import TiltDB
import TiltImport
import Zone0483
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0967

private noncomputable def pk3868 : Packet EdenMoment.prices 3868 Bundle0483.v4 :=
  witness% EdenMoment.prices 3868 Zone483.valid4 Bundle0483.v4
private theorem check3868 : test 3868 Bundle0483.v4 (EdenMoment.prices 3868) pk3868.result = true := by decide +kernel
theorem ok3868 : Done EdenMoment.prices 3868 := ⟨Bundle0483.v4,pk3868,check3868⟩

private noncomputable def pk3869 : Packet EdenMoment.prices 3869 Bundle0483.v5 :=
  witness% EdenMoment.prices 3869 Zone483.valid5 Bundle0483.v5
private theorem check3869 : test 3869 Bundle0483.v5 (EdenMoment.prices 3869) pk3869.result = true := by decide +kernel
theorem ok3869 : Done EdenMoment.prices 3869 := ⟨Bundle0483.v5,pk3869,check3869⟩

private noncomputable def pk3870 : Packet EdenMoment.prices 3870 Bundle0483.v6 :=
  witness% EdenMoment.prices 3870 Zone483.valid6 Bundle0483.v6
private theorem check3870 : test 3870 Bundle0483.v6 (EdenMoment.prices 3870) pk3870.result = true := by decide +kernel
theorem ok3870 : Done EdenMoment.prices 3870 := ⟨Bundle0483.v6,pk3870,check3870⟩

private noncomputable def pk3871 : Packet EdenMoment.prices 3871 Bundle0483.v7 :=
  witness% EdenMoment.prices 3871 Zone483.valid7 Bundle0483.v7
private theorem check3871 : test 3871 Bundle0483.v7 (EdenMoment.prices 3871) pk3871.result = true := by decide +kernel
theorem ok3871 : Done EdenMoment.prices 3871 := ⟨Bundle0483.v7,pk3871,check3871⟩
theorem ready : Complete prices 3868 3872 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3868) (EdenMoment.single ok3869)) (EdenMoment.merge (EdenMoment.single ok3870) (EdenMoment.single ok3871)))
end TiltSeg0967
#print axioms TiltSeg0967.ready
