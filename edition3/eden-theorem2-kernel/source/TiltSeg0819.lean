import TiltDB
import TiltImport
import Zone0409
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0819

private noncomputable def pk3276 : Packet EdenMoment.prices 3276 Bundle0409.v4 :=
  witness% EdenMoment.prices 3276 Zone409.valid4 Bundle0409.v4
private theorem check3276 : test 3276 Bundle0409.v4 (EdenMoment.prices 3276) pk3276.result = true := by decide +kernel
theorem ok3276 : Done EdenMoment.prices 3276 := ⟨Bundle0409.v4,pk3276,check3276⟩

private noncomputable def pk3277 : Packet EdenMoment.prices 3277 Bundle0409.v5 :=
  witness% EdenMoment.prices 3277 Zone409.valid5 Bundle0409.v5
private theorem check3277 : test 3277 Bundle0409.v5 (EdenMoment.prices 3277) pk3277.result = true := by decide +kernel
theorem ok3277 : Done EdenMoment.prices 3277 := ⟨Bundle0409.v5,pk3277,check3277⟩

private noncomputable def pk3278 : Packet EdenMoment.prices 3278 Bundle0409.v6 :=
  witness% EdenMoment.prices 3278 Zone409.valid6 Bundle0409.v6
private theorem check3278 : test 3278 Bundle0409.v6 (EdenMoment.prices 3278) pk3278.result = true := by decide +kernel
theorem ok3278 : Done EdenMoment.prices 3278 := ⟨Bundle0409.v6,pk3278,check3278⟩

private noncomputable def pk3279 : Packet EdenMoment.prices 3279 Bundle0409.v7 :=
  witness% EdenMoment.prices 3279 Zone409.valid7 Bundle0409.v7
private theorem check3279 : test 3279 Bundle0409.v7 (EdenMoment.prices 3279) pk3279.result = true := by decide +kernel
theorem ok3279 : Done EdenMoment.prices 3279 := ⟨Bundle0409.v7,pk3279,check3279⟩
theorem ready : Complete prices 3276 3280 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3276) (EdenMoment.single ok3277)) (EdenMoment.merge (EdenMoment.single ok3278) (EdenMoment.single ok3279)))
end TiltSeg0819
#print axioms TiltSeg0819.ready
