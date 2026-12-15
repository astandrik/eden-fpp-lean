import TiltDB
import TiltImport
import Zone0186
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0372

private noncomputable def pk1488 : Packet EdenMoment.prices 1488 Bundle0186.v0 :=
  witness% EdenMoment.prices 1488 Zone186.valid0 Bundle0186.v0
private theorem check1488 : test 1488 Bundle0186.v0 (EdenMoment.prices 1488) pk1488.result = true := by decide +kernel
theorem ok1488 : Done EdenMoment.prices 1488 := ⟨Bundle0186.v0,pk1488,check1488⟩

private noncomputable def pk1489 : Packet EdenMoment.prices 1489 Bundle0186.v1 :=
  witness% EdenMoment.prices 1489 Zone186.valid1 Bundle0186.v1
private theorem check1489 : test 1489 Bundle0186.v1 (EdenMoment.prices 1489) pk1489.result = true := by decide +kernel
theorem ok1489 : Done EdenMoment.prices 1489 := ⟨Bundle0186.v1,pk1489,check1489⟩

private noncomputable def pk1490 : Packet EdenMoment.prices 1490 Bundle0186.v2 :=
  witness% EdenMoment.prices 1490 Zone186.valid2 Bundle0186.v2
private theorem check1490 : test 1490 Bundle0186.v2 (EdenMoment.prices 1490) pk1490.result = true := by decide +kernel
theorem ok1490 : Done EdenMoment.prices 1490 := ⟨Bundle0186.v2,pk1490,check1490⟩

private noncomputable def pk1491 : Packet EdenMoment.prices 1491 Bundle0186.v3 :=
  witness% EdenMoment.prices 1491 Zone186.valid3 Bundle0186.v3
private theorem check1491 : test 1491 Bundle0186.v3 (EdenMoment.prices 1491) pk1491.result = true := by decide +kernel
theorem ok1491 : Done EdenMoment.prices 1491 := ⟨Bundle0186.v3,pk1491,check1491⟩
theorem ready : Complete prices 1488 1492 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1488) (EdenMoment.single ok1489)) (EdenMoment.merge (EdenMoment.single ok1490) (EdenMoment.single ok1491)))
end TiltSeg0372
#print axioms TiltSeg0372.ready
