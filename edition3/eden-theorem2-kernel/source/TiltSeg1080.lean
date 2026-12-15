import TiltDB
import TiltImport
import Zone0540
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1080

private noncomputable def pk4320 : Packet EdenMoment.prices 4320 Bundle0540.v0 :=
  witness% EdenMoment.prices 4320 Zone540.valid0 Bundle0540.v0
private theorem check4320 : test 4320 Bundle0540.v0 (EdenMoment.prices 4320) pk4320.result = true := by decide +kernel
theorem ok4320 : Done EdenMoment.prices 4320 := ⟨Bundle0540.v0,pk4320,check4320⟩

private noncomputable def pk4321 : Packet EdenMoment.prices 4321 Bundle0540.v1 :=
  witness% EdenMoment.prices 4321 Zone540.valid1 Bundle0540.v1
private theorem check4321 : test 4321 Bundle0540.v1 (EdenMoment.prices 4321) pk4321.result = true := by decide +kernel
theorem ok4321 : Done EdenMoment.prices 4321 := ⟨Bundle0540.v1,pk4321,check4321⟩

private noncomputable def pk4322 : Packet EdenMoment.prices 4322 Bundle0540.v2 :=
  witness% EdenMoment.prices 4322 Zone540.valid2 Bundle0540.v2
private theorem check4322 : test 4322 Bundle0540.v2 (EdenMoment.prices 4322) pk4322.result = true := by decide +kernel
theorem ok4322 : Done EdenMoment.prices 4322 := ⟨Bundle0540.v2,pk4322,check4322⟩

private noncomputable def pk4323 : Packet EdenMoment.prices 4323 Bundle0540.v3 :=
  witness% EdenMoment.prices 4323 Zone540.valid3 Bundle0540.v3
private theorem check4323 : test 4323 Bundle0540.v3 (EdenMoment.prices 4323) pk4323.result = true := by decide +kernel
theorem ok4323 : Done EdenMoment.prices 4323 := ⟨Bundle0540.v3,pk4323,check4323⟩
theorem ready : Complete prices 4320 4324 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4320) (EdenMoment.single ok4321)) (EdenMoment.merge (EdenMoment.single ok4322) (EdenMoment.single ok4323)))
end TiltSeg1080
#print axioms TiltSeg1080.ready
