import TiltDB
import TiltImport
import Zone0418
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0836

private noncomputable def pk3344 : Packet EdenMoment.prices 3344 Bundle0418.v0 :=
  witness% EdenMoment.prices 3344 Zone418.valid0 Bundle0418.v0
private theorem check3344 : test 3344 Bundle0418.v0 (EdenMoment.prices 3344) pk3344.result = true := by decide +kernel
theorem ok3344 : Done EdenMoment.prices 3344 := ⟨Bundle0418.v0,pk3344,check3344⟩

private noncomputable def pk3345 : Packet EdenMoment.prices 3345 Bundle0418.v1 :=
  witness% EdenMoment.prices 3345 Zone418.valid1 Bundle0418.v1
private theorem check3345 : test 3345 Bundle0418.v1 (EdenMoment.prices 3345) pk3345.result = true := by decide +kernel
theorem ok3345 : Done EdenMoment.prices 3345 := ⟨Bundle0418.v1,pk3345,check3345⟩

private noncomputable def pk3346 : Packet EdenMoment.prices 3346 Bundle0418.v2 :=
  witness% EdenMoment.prices 3346 Zone418.valid2 Bundle0418.v2
private theorem check3346 : test 3346 Bundle0418.v2 (EdenMoment.prices 3346) pk3346.result = true := by decide +kernel
theorem ok3346 : Done EdenMoment.prices 3346 := ⟨Bundle0418.v2,pk3346,check3346⟩

private noncomputable def pk3347 : Packet EdenMoment.prices 3347 Bundle0418.v3 :=
  witness% EdenMoment.prices 3347 Zone418.valid3 Bundle0418.v3
private theorem check3347 : test 3347 Bundle0418.v3 (EdenMoment.prices 3347) pk3347.result = true := by decide +kernel
theorem ok3347 : Done EdenMoment.prices 3347 := ⟨Bundle0418.v3,pk3347,check3347⟩
theorem ready : Complete prices 3344 3348 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3344) (EdenMoment.single ok3345)) (EdenMoment.merge (EdenMoment.single ok3346) (EdenMoment.single ok3347)))
end TiltSeg0836
#print axioms TiltSeg0836.ready
