import TiltDB
import TiltImport
import Zone0469
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0939

private noncomputable def pk3756 : Packet EdenMoment.prices 3756 Bundle0469.v4 :=
  witness% EdenMoment.prices 3756 Zone469.valid4 Bundle0469.v4
private theorem check3756 : test 3756 Bundle0469.v4 (EdenMoment.prices 3756) pk3756.result = true := by decide +kernel
theorem ok3756 : Done EdenMoment.prices 3756 := ⟨Bundle0469.v4,pk3756,check3756⟩

private noncomputable def pk3757 : Packet EdenMoment.prices 3757 Bundle0469.v5 :=
  witness% EdenMoment.prices 3757 Zone469.valid5 Bundle0469.v5
private theorem check3757 : test 3757 Bundle0469.v5 (EdenMoment.prices 3757) pk3757.result = true := by decide +kernel
theorem ok3757 : Done EdenMoment.prices 3757 := ⟨Bundle0469.v5,pk3757,check3757⟩

private noncomputable def pk3758 : Packet EdenMoment.prices 3758 Bundle0469.v6 :=
  witness% EdenMoment.prices 3758 Zone469.valid6 Bundle0469.v6
private theorem check3758 : test 3758 Bundle0469.v6 (EdenMoment.prices 3758) pk3758.result = true := by decide +kernel
theorem ok3758 : Done EdenMoment.prices 3758 := ⟨Bundle0469.v6,pk3758,check3758⟩

private noncomputable def pk3759 : Packet EdenMoment.prices 3759 Bundle0469.v7 :=
  witness% EdenMoment.prices 3759 Zone469.valid7 Bundle0469.v7
private theorem check3759 : test 3759 Bundle0469.v7 (EdenMoment.prices 3759) pk3759.result = true := by decide +kernel
theorem ok3759 : Done EdenMoment.prices 3759 := ⟨Bundle0469.v7,pk3759,check3759⟩
theorem ready : Complete prices 3756 3760 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3756) (EdenMoment.single ok3757)) (EdenMoment.merge (EdenMoment.single ok3758) (EdenMoment.single ok3759)))
end TiltSeg0939
#print axioms TiltSeg0939.ready
