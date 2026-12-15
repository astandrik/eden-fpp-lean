import TiltDB
import TiltImport
import Zone0183
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0366

private noncomputable def pk1464 : Packet EdenMoment.prices 1464 Bundle0183.v0 :=
  witness% EdenMoment.prices 1464 Zone183.valid0 Bundle0183.v0
private theorem check1464 : test 1464 Bundle0183.v0 (EdenMoment.prices 1464) pk1464.result = true := by decide +kernel
theorem ok1464 : Done EdenMoment.prices 1464 := ⟨Bundle0183.v0,pk1464,check1464⟩

private noncomputable def pk1465 : Packet EdenMoment.prices 1465 Bundle0183.v1 :=
  witness% EdenMoment.prices 1465 Zone183.valid1 Bundle0183.v1
private theorem check1465 : test 1465 Bundle0183.v1 (EdenMoment.prices 1465) pk1465.result = true := by decide +kernel
theorem ok1465 : Done EdenMoment.prices 1465 := ⟨Bundle0183.v1,pk1465,check1465⟩

private noncomputable def pk1466 : Packet EdenMoment.prices 1466 Bundle0183.v2 :=
  witness% EdenMoment.prices 1466 Zone183.valid2 Bundle0183.v2
private theorem check1466 : test 1466 Bundle0183.v2 (EdenMoment.prices 1466) pk1466.result = true := by decide +kernel
theorem ok1466 : Done EdenMoment.prices 1466 := ⟨Bundle0183.v2,pk1466,check1466⟩

private noncomputable def pk1467 : Packet EdenMoment.prices 1467 Bundle0183.v3 :=
  witness% EdenMoment.prices 1467 Zone183.valid3 Bundle0183.v3
private theorem check1467 : test 1467 Bundle0183.v3 (EdenMoment.prices 1467) pk1467.result = true := by decide +kernel
theorem ok1467 : Done EdenMoment.prices 1467 := ⟨Bundle0183.v3,pk1467,check1467⟩
theorem ready : Complete prices 1464 1468 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1464) (EdenMoment.single ok1465)) (EdenMoment.merge (EdenMoment.single ok1466) (EdenMoment.single ok1467)))
end TiltSeg0366
#print axioms TiltSeg0366.ready
