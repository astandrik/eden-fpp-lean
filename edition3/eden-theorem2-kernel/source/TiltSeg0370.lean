import TiltDB
import TiltImport
import Zone0185
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0370

private noncomputable def pk1480 : Packet EdenMoment.prices 1480 Bundle0185.v0 :=
  witness% EdenMoment.prices 1480 Zone185.valid0 Bundle0185.v0
private theorem check1480 : test 1480 Bundle0185.v0 (EdenMoment.prices 1480) pk1480.result = true := by decide +kernel
theorem ok1480 : Done EdenMoment.prices 1480 := ⟨Bundle0185.v0,pk1480,check1480⟩

private noncomputable def pk1481 : Packet EdenMoment.prices 1481 Bundle0185.v1 :=
  witness% EdenMoment.prices 1481 Zone185.valid1 Bundle0185.v1
private theorem check1481 : test 1481 Bundle0185.v1 (EdenMoment.prices 1481) pk1481.result = true := by decide +kernel
theorem ok1481 : Done EdenMoment.prices 1481 := ⟨Bundle0185.v1,pk1481,check1481⟩

private noncomputable def pk1482 : Packet EdenMoment.prices 1482 Bundle0185.v2 :=
  witness% EdenMoment.prices 1482 Zone185.valid2 Bundle0185.v2
private theorem check1482 : test 1482 Bundle0185.v2 (EdenMoment.prices 1482) pk1482.result = true := by decide +kernel
theorem ok1482 : Done EdenMoment.prices 1482 := ⟨Bundle0185.v2,pk1482,check1482⟩

private noncomputable def pk1483 : Packet EdenMoment.prices 1483 Bundle0185.v3 :=
  witness% EdenMoment.prices 1483 Zone185.valid3 Bundle0185.v3
private theorem check1483 : test 1483 Bundle0185.v3 (EdenMoment.prices 1483) pk1483.result = true := by decide +kernel
theorem ok1483 : Done EdenMoment.prices 1483 := ⟨Bundle0185.v3,pk1483,check1483⟩
theorem ready : Complete prices 1480 1484 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1480) (EdenMoment.single ok1481)) (EdenMoment.merge (EdenMoment.single ok1482) (EdenMoment.single ok1483)))
end TiltSeg0370
#print axioms TiltSeg0370.ready
