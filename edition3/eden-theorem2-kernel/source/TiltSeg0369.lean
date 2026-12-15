import TiltDB
import TiltImport
import Zone0184
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0369

private noncomputable def pk1476 : Packet EdenMoment.prices 1476 Bundle0184.v4 :=
  witness% EdenMoment.prices 1476 Zone184.valid4 Bundle0184.v4
private theorem check1476 : test 1476 Bundle0184.v4 (EdenMoment.prices 1476) pk1476.result = true := by decide +kernel
theorem ok1476 : Done EdenMoment.prices 1476 := ⟨Bundle0184.v4,pk1476,check1476⟩

private noncomputable def pk1477 : Packet EdenMoment.prices 1477 Bundle0184.v5 :=
  witness% EdenMoment.prices 1477 Zone184.valid5 Bundle0184.v5
private theorem check1477 : test 1477 Bundle0184.v5 (EdenMoment.prices 1477) pk1477.result = true := by decide +kernel
theorem ok1477 : Done EdenMoment.prices 1477 := ⟨Bundle0184.v5,pk1477,check1477⟩

private noncomputable def pk1478 : Packet EdenMoment.prices 1478 Bundle0184.v6 :=
  witness% EdenMoment.prices 1478 Zone184.valid6 Bundle0184.v6
private theorem check1478 : test 1478 Bundle0184.v6 (EdenMoment.prices 1478) pk1478.result = true := by decide +kernel
theorem ok1478 : Done EdenMoment.prices 1478 := ⟨Bundle0184.v6,pk1478,check1478⟩

private noncomputable def pk1479 : Packet EdenMoment.prices 1479 Bundle0184.v7 :=
  witness% EdenMoment.prices 1479 Zone184.valid7 Bundle0184.v7
private theorem check1479 : test 1479 Bundle0184.v7 (EdenMoment.prices 1479) pk1479.result = true := by decide +kernel
theorem ok1479 : Done EdenMoment.prices 1479 := ⟨Bundle0184.v7,pk1479,check1479⟩
theorem ready : Complete prices 1476 1480 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1476) (EdenMoment.single ok1477)) (EdenMoment.merge (EdenMoment.single ok1478) (EdenMoment.single ok1479)))
end TiltSeg0369
#print axioms TiltSeg0369.ready
