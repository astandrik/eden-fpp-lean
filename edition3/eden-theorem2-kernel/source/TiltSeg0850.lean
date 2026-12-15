import TiltDB
import TiltImport
import Zone0425
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0850

private noncomputable def pk3400 : Packet EdenMoment.prices 3400 Bundle0425.v0 :=
  witness% EdenMoment.prices 3400 Zone425.valid0 Bundle0425.v0
private theorem check3400 : test 3400 Bundle0425.v0 (EdenMoment.prices 3400) pk3400.result = true := by decide +kernel
theorem ok3400 : Done EdenMoment.prices 3400 := ⟨Bundle0425.v0,pk3400,check3400⟩

private noncomputable def pk3401 : Packet EdenMoment.prices 3401 Bundle0425.v1 :=
  witness% EdenMoment.prices 3401 Zone425.valid1 Bundle0425.v1
private theorem check3401 : test 3401 Bundle0425.v1 (EdenMoment.prices 3401) pk3401.result = true := by decide +kernel
theorem ok3401 : Done EdenMoment.prices 3401 := ⟨Bundle0425.v1,pk3401,check3401⟩

private noncomputable def pk3402 : Packet EdenMoment.prices 3402 Bundle0425.v2 :=
  witness% EdenMoment.prices 3402 Zone425.valid2 Bundle0425.v2
private theorem check3402 : test 3402 Bundle0425.v2 (EdenMoment.prices 3402) pk3402.result = true := by decide +kernel
theorem ok3402 : Done EdenMoment.prices 3402 := ⟨Bundle0425.v2,pk3402,check3402⟩

private noncomputable def pk3403 : Packet EdenMoment.prices 3403 Bundle0425.v3 :=
  witness% EdenMoment.prices 3403 Zone425.valid3 Bundle0425.v3
private theorem check3403 : test 3403 Bundle0425.v3 (EdenMoment.prices 3403) pk3403.result = true := by decide +kernel
theorem ok3403 : Done EdenMoment.prices 3403 := ⟨Bundle0425.v3,pk3403,check3403⟩
theorem ready : Complete prices 3400 3404 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3400) (EdenMoment.single ok3401)) (EdenMoment.merge (EdenMoment.single ok3402) (EdenMoment.single ok3403)))
end TiltSeg0850
#print axioms TiltSeg0850.ready
