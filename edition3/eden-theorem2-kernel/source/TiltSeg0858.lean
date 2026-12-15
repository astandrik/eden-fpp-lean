import TiltDB
import TiltImport
import Zone0429
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0858

private noncomputable def pk3432 : Packet EdenMoment.prices 3432 Bundle0429.v0 :=
  witness% EdenMoment.prices 3432 Zone429.valid0 Bundle0429.v0
private theorem check3432 : test 3432 Bundle0429.v0 (EdenMoment.prices 3432) pk3432.result = true := by decide +kernel
theorem ok3432 : Done EdenMoment.prices 3432 := ⟨Bundle0429.v0,pk3432,check3432⟩

private noncomputable def pk3433 : Packet EdenMoment.prices 3433 Bundle0429.v1 :=
  witness% EdenMoment.prices 3433 Zone429.valid1 Bundle0429.v1
private theorem check3433 : test 3433 Bundle0429.v1 (EdenMoment.prices 3433) pk3433.result = true := by decide +kernel
theorem ok3433 : Done EdenMoment.prices 3433 := ⟨Bundle0429.v1,pk3433,check3433⟩

private noncomputable def pk3434 : Packet EdenMoment.prices 3434 Bundle0429.v2 :=
  witness% EdenMoment.prices 3434 Zone429.valid2 Bundle0429.v2
private theorem check3434 : test 3434 Bundle0429.v2 (EdenMoment.prices 3434) pk3434.result = true := by decide +kernel
theorem ok3434 : Done EdenMoment.prices 3434 := ⟨Bundle0429.v2,pk3434,check3434⟩

private noncomputable def pk3435 : Packet EdenMoment.prices 3435 Bundle0429.v3 :=
  witness% EdenMoment.prices 3435 Zone429.valid3 Bundle0429.v3
private theorem check3435 : test 3435 Bundle0429.v3 (EdenMoment.prices 3435) pk3435.result = true := by decide +kernel
theorem ok3435 : Done EdenMoment.prices 3435 := ⟨Bundle0429.v3,pk3435,check3435⟩
theorem ready : Complete prices 3432 3436 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3432) (EdenMoment.single ok3433)) (EdenMoment.merge (EdenMoment.single ok3434) (EdenMoment.single ok3435)))
end TiltSeg0858
#print axioms TiltSeg0858.ready
