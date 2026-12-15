import TiltDB
import TiltImport
import Zone0469
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0938

private noncomputable def pk3752 : Packet EdenMoment.prices 3752 Bundle0469.v0 :=
  witness% EdenMoment.prices 3752 Zone469.valid0 Bundle0469.v0
private theorem check3752 : test 3752 Bundle0469.v0 (EdenMoment.prices 3752) pk3752.result = true := by decide +kernel
theorem ok3752 : Done EdenMoment.prices 3752 := ⟨Bundle0469.v0,pk3752,check3752⟩

private noncomputable def pk3753 : Packet EdenMoment.prices 3753 Bundle0469.v1 :=
  witness% EdenMoment.prices 3753 Zone469.valid1 Bundle0469.v1
private theorem check3753 : test 3753 Bundle0469.v1 (EdenMoment.prices 3753) pk3753.result = true := by decide +kernel
theorem ok3753 : Done EdenMoment.prices 3753 := ⟨Bundle0469.v1,pk3753,check3753⟩

private noncomputable def pk3754 : Packet EdenMoment.prices 3754 Bundle0469.v2 :=
  witness% EdenMoment.prices 3754 Zone469.valid2 Bundle0469.v2
private theorem check3754 : test 3754 Bundle0469.v2 (EdenMoment.prices 3754) pk3754.result = true := by decide +kernel
theorem ok3754 : Done EdenMoment.prices 3754 := ⟨Bundle0469.v2,pk3754,check3754⟩

private noncomputable def pk3755 : Packet EdenMoment.prices 3755 Bundle0469.v3 :=
  witness% EdenMoment.prices 3755 Zone469.valid3 Bundle0469.v3
private theorem check3755 : test 3755 Bundle0469.v3 (EdenMoment.prices 3755) pk3755.result = true := by decide +kernel
theorem ok3755 : Done EdenMoment.prices 3755 := ⟨Bundle0469.v3,pk3755,check3755⟩
theorem ready : Complete prices 3752 3756 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3752) (EdenMoment.single ok3753)) (EdenMoment.merge (EdenMoment.single ok3754) (EdenMoment.single ok3755)))
end TiltSeg0938
#print axioms TiltSeg0938.ready
