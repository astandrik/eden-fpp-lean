import TiltDB
import TiltImport
import Zone0665
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1330

private noncomputable def pk5320 : Packet EdenMoment.prices 5320 Bundle0665.v0 :=
  witness% EdenMoment.prices 5320 Zone665.valid0 Bundle0665.v0
private theorem check5320 : test 5320 Bundle0665.v0 (EdenMoment.prices 5320) pk5320.result = true := by decide +kernel
theorem ok5320 : Done EdenMoment.prices 5320 := ⟨Bundle0665.v0,pk5320,check5320⟩

private noncomputable def pk5321 : Packet EdenMoment.prices 5321 Bundle0665.v1 :=
  witness% EdenMoment.prices 5321 Zone665.valid1 Bundle0665.v1
private theorem check5321 : test 5321 Bundle0665.v1 (EdenMoment.prices 5321) pk5321.result = true := by decide +kernel
theorem ok5321 : Done EdenMoment.prices 5321 := ⟨Bundle0665.v1,pk5321,check5321⟩

private noncomputable def pk5322 : Packet EdenMoment.prices 5322 Bundle0665.v2 :=
  witness% EdenMoment.prices 5322 Zone665.valid2 Bundle0665.v2
private theorem check5322 : test 5322 Bundle0665.v2 (EdenMoment.prices 5322) pk5322.result = true := by decide +kernel
theorem ok5322 : Done EdenMoment.prices 5322 := ⟨Bundle0665.v2,pk5322,check5322⟩

private noncomputable def pk5323 : Packet EdenMoment.prices 5323 Bundle0665.v3 :=
  witness% EdenMoment.prices 5323 Zone665.valid3 Bundle0665.v3
private theorem check5323 : test 5323 Bundle0665.v3 (EdenMoment.prices 5323) pk5323.result = true := by decide +kernel
theorem ok5323 : Done EdenMoment.prices 5323 := ⟨Bundle0665.v3,pk5323,check5323⟩
theorem ready : Complete prices 5320 5324 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5320) (EdenMoment.single ok5321)) (EdenMoment.merge (EdenMoment.single ok5322) (EdenMoment.single ok5323)))
end TiltSeg1330
#print axioms TiltSeg1330.ready
