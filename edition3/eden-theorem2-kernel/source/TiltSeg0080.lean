import TiltDB
import TiltImport
import Zone0040
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0080

private noncomputable def pk320 : Packet EdenMoment.prices 320 Bundle0040.v0 :=
  witness% EdenMoment.prices 320 Zone40.valid0 Bundle0040.v0
private theorem check320 : test 320 Bundle0040.v0 (EdenMoment.prices 320) pk320.result = true := by decide +kernel
theorem ok320 : Done EdenMoment.prices 320 := ⟨Bundle0040.v0,pk320,check320⟩

private noncomputable def pk321 : Packet EdenMoment.prices 321 Bundle0040.v1 :=
  witness% EdenMoment.prices 321 Zone40.valid1 Bundle0040.v1
private theorem check321 : test 321 Bundle0040.v1 (EdenMoment.prices 321) pk321.result = true := by decide +kernel
theorem ok321 : Done EdenMoment.prices 321 := ⟨Bundle0040.v1,pk321,check321⟩

private noncomputable def pk322 : Packet EdenMoment.prices 322 Bundle0040.v2 :=
  witness% EdenMoment.prices 322 Zone40.valid2 Bundle0040.v2
private theorem check322 : test 322 Bundle0040.v2 (EdenMoment.prices 322) pk322.result = true := by decide +kernel
theorem ok322 : Done EdenMoment.prices 322 := ⟨Bundle0040.v2,pk322,check322⟩

private noncomputable def pk323 : Packet EdenMoment.prices 323 Bundle0040.v3 :=
  witness% EdenMoment.prices 323 Zone40.valid3 Bundle0040.v3
private theorem check323 : test 323 Bundle0040.v3 (EdenMoment.prices 323) pk323.result = true := by decide +kernel
theorem ok323 : Done EdenMoment.prices 323 := ⟨Bundle0040.v3,pk323,check323⟩
theorem ready : Complete prices 320 324 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok320) (EdenMoment.single ok321)) (EdenMoment.merge (EdenMoment.single ok322) (EdenMoment.single ok323)))
end TiltSeg0080
#print axioms TiltSeg0080.ready
