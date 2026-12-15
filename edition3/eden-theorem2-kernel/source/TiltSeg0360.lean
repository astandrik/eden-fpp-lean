import TiltDB
import TiltImport
import Zone0180
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0360

private noncomputable def pk1440 : Packet EdenMoment.prices 1440 Bundle0180.v0 :=
  witness% EdenMoment.prices 1440 Zone180.valid0 Bundle0180.v0
private theorem check1440 : test 1440 Bundle0180.v0 (EdenMoment.prices 1440) pk1440.result = true := by decide +kernel
theorem ok1440 : Done EdenMoment.prices 1440 := ⟨Bundle0180.v0,pk1440,check1440⟩

private noncomputable def pk1441 : Packet EdenMoment.prices 1441 Bundle0180.v1 :=
  witness% EdenMoment.prices 1441 Zone180.valid1 Bundle0180.v1
private theorem check1441 : test 1441 Bundle0180.v1 (EdenMoment.prices 1441) pk1441.result = true := by decide +kernel
theorem ok1441 : Done EdenMoment.prices 1441 := ⟨Bundle0180.v1,pk1441,check1441⟩

private noncomputable def pk1442 : Packet EdenMoment.prices 1442 Bundle0180.v2 :=
  witness% EdenMoment.prices 1442 Zone180.valid2 Bundle0180.v2
private theorem check1442 : test 1442 Bundle0180.v2 (EdenMoment.prices 1442) pk1442.result = true := by decide +kernel
theorem ok1442 : Done EdenMoment.prices 1442 := ⟨Bundle0180.v2,pk1442,check1442⟩

private noncomputable def pk1443 : Packet EdenMoment.prices 1443 Bundle0180.v3 :=
  witness% EdenMoment.prices 1443 Zone180.valid3 Bundle0180.v3
private theorem check1443 : test 1443 Bundle0180.v3 (EdenMoment.prices 1443) pk1443.result = true := by decide +kernel
theorem ok1443 : Done EdenMoment.prices 1443 := ⟨Bundle0180.v3,pk1443,check1443⟩
theorem ready : Complete prices 1440 1444 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1440) (EdenMoment.single ok1441)) (EdenMoment.merge (EdenMoment.single ok1442) (EdenMoment.single ok1443)))
end TiltSeg0360
#print axioms TiltSeg0360.ready
