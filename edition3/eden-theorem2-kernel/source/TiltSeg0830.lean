import TiltDB
import TiltImport
import Zone0415
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0830

private noncomputable def pk3320 : Packet EdenMoment.prices 3320 Bundle0415.v0 :=
  witness% EdenMoment.prices 3320 Zone415.valid0 Bundle0415.v0
private theorem check3320 : test 3320 Bundle0415.v0 (EdenMoment.prices 3320) pk3320.result = true := by decide +kernel
theorem ok3320 : Done EdenMoment.prices 3320 := ⟨Bundle0415.v0,pk3320,check3320⟩

private noncomputable def pk3321 : Packet EdenMoment.prices 3321 Bundle0415.v1 :=
  witness% EdenMoment.prices 3321 Zone415.valid1 Bundle0415.v1
private theorem check3321 : test 3321 Bundle0415.v1 (EdenMoment.prices 3321) pk3321.result = true := by decide +kernel
theorem ok3321 : Done EdenMoment.prices 3321 := ⟨Bundle0415.v1,pk3321,check3321⟩

private noncomputable def pk3322 : Packet EdenMoment.prices 3322 Bundle0415.v2 :=
  witness% EdenMoment.prices 3322 Zone415.valid2 Bundle0415.v2
private theorem check3322 : test 3322 Bundle0415.v2 (EdenMoment.prices 3322) pk3322.result = true := by decide +kernel
theorem ok3322 : Done EdenMoment.prices 3322 := ⟨Bundle0415.v2,pk3322,check3322⟩

private noncomputable def pk3323 : Packet EdenMoment.prices 3323 Bundle0415.v3 :=
  witness% EdenMoment.prices 3323 Zone415.valid3 Bundle0415.v3
private theorem check3323 : test 3323 Bundle0415.v3 (EdenMoment.prices 3323) pk3323.result = true := by decide +kernel
theorem ok3323 : Done EdenMoment.prices 3323 := ⟨Bundle0415.v3,pk3323,check3323⟩
theorem ready : Complete prices 3320 3324 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3320) (EdenMoment.single ok3321)) (EdenMoment.merge (EdenMoment.single ok3322) (EdenMoment.single ok3323)))
end TiltSeg0830
#print axioms TiltSeg0830.ready
