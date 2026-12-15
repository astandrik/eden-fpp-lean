import TiltDB
import TiltImport
import Zone0183
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0367

private noncomputable def pk1468 : Packet EdenMoment.prices 1468 Bundle0183.v4 :=
  witness% EdenMoment.prices 1468 Zone183.valid4 Bundle0183.v4
private theorem check1468 : test 1468 Bundle0183.v4 (EdenMoment.prices 1468) pk1468.result = true := by decide +kernel
theorem ok1468 : Done EdenMoment.prices 1468 := ⟨Bundle0183.v4,pk1468,check1468⟩

private noncomputable def pk1469 : Packet EdenMoment.prices 1469 Bundle0183.v5 :=
  witness% EdenMoment.prices 1469 Zone183.valid5 Bundle0183.v5
private theorem check1469 : test 1469 Bundle0183.v5 (EdenMoment.prices 1469) pk1469.result = true := by decide +kernel
theorem ok1469 : Done EdenMoment.prices 1469 := ⟨Bundle0183.v5,pk1469,check1469⟩

private noncomputable def pk1470 : Packet EdenMoment.prices 1470 Bundle0183.v6 :=
  witness% EdenMoment.prices 1470 Zone183.valid6 Bundle0183.v6
private theorem check1470 : test 1470 Bundle0183.v6 (EdenMoment.prices 1470) pk1470.result = true := by decide +kernel
theorem ok1470 : Done EdenMoment.prices 1470 := ⟨Bundle0183.v6,pk1470,check1470⟩

private noncomputable def pk1471 : Packet EdenMoment.prices 1471 Bundle0183.v7 :=
  witness% EdenMoment.prices 1471 Zone183.valid7 Bundle0183.v7
private theorem check1471 : test 1471 Bundle0183.v7 (EdenMoment.prices 1471) pk1471.result = true := by decide +kernel
theorem ok1471 : Done EdenMoment.prices 1471 := ⟨Bundle0183.v7,pk1471,check1471⟩
theorem ready : Complete prices 1468 1472 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1468) (EdenMoment.single ok1469)) (EdenMoment.merge (EdenMoment.single ok1470) (EdenMoment.single ok1471)))
end TiltSeg0367
#print axioms TiltSeg0367.ready
