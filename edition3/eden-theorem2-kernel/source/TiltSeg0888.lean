import TiltDB
import TiltImport
import Zone0444
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0888

private noncomputable def pk3552 : Packet EdenMoment.prices 3552 Bundle0444.v0 :=
  witness% EdenMoment.prices 3552 Zone444.valid0 Bundle0444.v0
private theorem check3552 : test 3552 Bundle0444.v0 (EdenMoment.prices 3552) pk3552.result = true := by decide +kernel
theorem ok3552 : Done EdenMoment.prices 3552 := ⟨Bundle0444.v0,pk3552,check3552⟩

private noncomputable def pk3553 : Packet EdenMoment.prices 3553 Bundle0444.v1 :=
  witness% EdenMoment.prices 3553 Zone444.valid1 Bundle0444.v1
private theorem check3553 : test 3553 Bundle0444.v1 (EdenMoment.prices 3553) pk3553.result = true := by decide +kernel
theorem ok3553 : Done EdenMoment.prices 3553 := ⟨Bundle0444.v1,pk3553,check3553⟩

private noncomputable def pk3554 : Packet EdenMoment.prices 3554 Bundle0444.v2 :=
  witness% EdenMoment.prices 3554 Zone444.valid2 Bundle0444.v2
private theorem check3554 : test 3554 Bundle0444.v2 (EdenMoment.prices 3554) pk3554.result = true := by decide +kernel
theorem ok3554 : Done EdenMoment.prices 3554 := ⟨Bundle0444.v2,pk3554,check3554⟩

private noncomputable def pk3555 : Packet EdenMoment.prices 3555 Bundle0444.v3 :=
  witness% EdenMoment.prices 3555 Zone444.valid3 Bundle0444.v3
private theorem check3555 : test 3555 Bundle0444.v3 (EdenMoment.prices 3555) pk3555.result = true := by decide +kernel
theorem ok3555 : Done EdenMoment.prices 3555 := ⟨Bundle0444.v3,pk3555,check3555⟩
theorem ready : Complete prices 3552 3556 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3552) (EdenMoment.single ok3553)) (EdenMoment.merge (EdenMoment.single ok3554) (EdenMoment.single ok3555)))
end TiltSeg0888
#print axioms TiltSeg0888.ready
