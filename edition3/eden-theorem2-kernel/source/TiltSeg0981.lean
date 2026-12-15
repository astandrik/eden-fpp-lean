import TiltDB
import TiltImport
import Zone0490
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0981

private noncomputable def pk3924 : Packet EdenMoment.prices 3924 Bundle0490.v4 :=
  witness% EdenMoment.prices 3924 Zone490.valid4 Bundle0490.v4
private theorem check3924 : test 3924 Bundle0490.v4 (EdenMoment.prices 3924) pk3924.result = true := by decide +kernel
theorem ok3924 : Done EdenMoment.prices 3924 := ⟨Bundle0490.v4,pk3924,check3924⟩

private noncomputable def pk3925 : Packet EdenMoment.prices 3925 Bundle0490.v5 :=
  witness% EdenMoment.prices 3925 Zone490.valid5 Bundle0490.v5
private theorem check3925 : test 3925 Bundle0490.v5 (EdenMoment.prices 3925) pk3925.result = true := by decide +kernel
theorem ok3925 : Done EdenMoment.prices 3925 := ⟨Bundle0490.v5,pk3925,check3925⟩

private noncomputable def pk3926 : Packet EdenMoment.prices 3926 Bundle0490.v6 :=
  witness% EdenMoment.prices 3926 Zone490.valid6 Bundle0490.v6
private theorem check3926 : test 3926 Bundle0490.v6 (EdenMoment.prices 3926) pk3926.result = true := by decide +kernel
theorem ok3926 : Done EdenMoment.prices 3926 := ⟨Bundle0490.v6,pk3926,check3926⟩

private noncomputable def pk3927 : Packet EdenMoment.prices 3927 Bundle0490.v7 :=
  witness% EdenMoment.prices 3927 Zone490.valid7 Bundle0490.v7
private theorem check3927 : test 3927 Bundle0490.v7 (EdenMoment.prices 3927) pk3927.result = true := by decide +kernel
theorem ok3927 : Done EdenMoment.prices 3927 := ⟨Bundle0490.v7,pk3927,check3927⟩
theorem ready : Complete prices 3924 3928 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3924) (EdenMoment.single ok3925)) (EdenMoment.merge (EdenMoment.single ok3926) (EdenMoment.single ok3927)))
end TiltSeg0981
#print axioms TiltSeg0981.ready
