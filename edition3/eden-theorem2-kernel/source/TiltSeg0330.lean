import TiltDB
import TiltImport
import Zone0165
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0330

private noncomputable def pk1320 : Packet EdenMoment.prices 1320 Bundle0165.v0 :=
  witness% EdenMoment.prices 1320 Zone165.valid0 Bundle0165.v0
private theorem check1320 : test 1320 Bundle0165.v0 (EdenMoment.prices 1320) pk1320.result = true := by decide +kernel
theorem ok1320 : Done EdenMoment.prices 1320 := ⟨Bundle0165.v0,pk1320,check1320⟩

private noncomputable def pk1321 : Packet EdenMoment.prices 1321 Bundle0165.v1 :=
  witness% EdenMoment.prices 1321 Zone165.valid1 Bundle0165.v1
private theorem check1321 : test 1321 Bundle0165.v1 (EdenMoment.prices 1321) pk1321.result = true := by decide +kernel
theorem ok1321 : Done EdenMoment.prices 1321 := ⟨Bundle0165.v1,pk1321,check1321⟩

private noncomputable def pk1322 : Packet EdenMoment.prices 1322 Bundle0165.v2 :=
  witness% EdenMoment.prices 1322 Zone165.valid2 Bundle0165.v2
private theorem check1322 : test 1322 Bundle0165.v2 (EdenMoment.prices 1322) pk1322.result = true := by decide +kernel
theorem ok1322 : Done EdenMoment.prices 1322 := ⟨Bundle0165.v2,pk1322,check1322⟩

private noncomputable def pk1323 : Packet EdenMoment.prices 1323 Bundle0165.v3 :=
  witness% EdenMoment.prices 1323 Zone165.valid3 Bundle0165.v3
private theorem check1323 : test 1323 Bundle0165.v3 (EdenMoment.prices 1323) pk1323.result = true := by decide +kernel
theorem ok1323 : Done EdenMoment.prices 1323 := ⟨Bundle0165.v3,pk1323,check1323⟩
theorem ready : Complete prices 1320 1324 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1320) (EdenMoment.single ok1321)) (EdenMoment.merge (EdenMoment.single ok1322) (EdenMoment.single ok1323)))
end TiltSeg0330
#print axioms TiltSeg0330.ready
