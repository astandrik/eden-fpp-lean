import TiltDB
import TiltImport
import Zone0427
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0854

private noncomputable def pk3416 : Packet EdenMoment.prices 3416 Bundle0427.v0 :=
  witness% EdenMoment.prices 3416 Zone427.valid0 Bundle0427.v0
private theorem check3416 : test 3416 Bundle0427.v0 (EdenMoment.prices 3416) pk3416.result = true := by decide +kernel
theorem ok3416 : Done EdenMoment.prices 3416 := ⟨Bundle0427.v0,pk3416,check3416⟩

private noncomputable def pk3417 : Packet EdenMoment.prices 3417 Bundle0427.v1 :=
  witness% EdenMoment.prices 3417 Zone427.valid1 Bundle0427.v1
private theorem check3417 : test 3417 Bundle0427.v1 (EdenMoment.prices 3417) pk3417.result = true := by decide +kernel
theorem ok3417 : Done EdenMoment.prices 3417 := ⟨Bundle0427.v1,pk3417,check3417⟩

private noncomputable def pk3418 : Packet EdenMoment.prices 3418 Bundle0427.v2 :=
  witness% EdenMoment.prices 3418 Zone427.valid2 Bundle0427.v2
private theorem check3418 : test 3418 Bundle0427.v2 (EdenMoment.prices 3418) pk3418.result = true := by decide +kernel
theorem ok3418 : Done EdenMoment.prices 3418 := ⟨Bundle0427.v2,pk3418,check3418⟩

private noncomputable def pk3419 : Packet EdenMoment.prices 3419 Bundle0427.v3 :=
  witness% EdenMoment.prices 3419 Zone427.valid3 Bundle0427.v3
private theorem check3419 : test 3419 Bundle0427.v3 (EdenMoment.prices 3419) pk3419.result = true := by decide +kernel
theorem ok3419 : Done EdenMoment.prices 3419 := ⟨Bundle0427.v3,pk3419,check3419⟩
theorem ready : Complete prices 3416 3420 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3416) (EdenMoment.single ok3417)) (EdenMoment.merge (EdenMoment.single ok3418) (EdenMoment.single ok3419)))
end TiltSeg0854
#print axioms TiltSeg0854.ready
