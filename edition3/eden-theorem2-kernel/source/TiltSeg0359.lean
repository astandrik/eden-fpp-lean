import TiltDB
import TiltImport
import Zone0179
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0359

private noncomputable def pk1436 : Packet EdenMoment.prices 1436 Bundle0179.v4 :=
  witness% EdenMoment.prices 1436 Zone179.valid4 Bundle0179.v4
private theorem check1436 : test 1436 Bundle0179.v4 (EdenMoment.prices 1436) pk1436.result = true := by decide +kernel
theorem ok1436 : Done EdenMoment.prices 1436 := ⟨Bundle0179.v4,pk1436,check1436⟩

private noncomputable def pk1437 : Packet EdenMoment.prices 1437 Bundle0179.v5 :=
  witness% EdenMoment.prices 1437 Zone179.valid5 Bundle0179.v5
private theorem check1437 : test 1437 Bundle0179.v5 (EdenMoment.prices 1437) pk1437.result = true := by decide +kernel
theorem ok1437 : Done EdenMoment.prices 1437 := ⟨Bundle0179.v5,pk1437,check1437⟩

private noncomputable def pk1438 : Packet EdenMoment.prices 1438 Bundle0179.v6 :=
  witness% EdenMoment.prices 1438 Zone179.valid6 Bundle0179.v6
private theorem check1438 : test 1438 Bundle0179.v6 (EdenMoment.prices 1438) pk1438.result = true := by decide +kernel
theorem ok1438 : Done EdenMoment.prices 1438 := ⟨Bundle0179.v6,pk1438,check1438⟩

private noncomputable def pk1439 : Packet EdenMoment.prices 1439 Bundle0179.v7 :=
  witness% EdenMoment.prices 1439 Zone179.valid7 Bundle0179.v7
private theorem check1439 : test 1439 Bundle0179.v7 (EdenMoment.prices 1439) pk1439.result = true := by decide +kernel
theorem ok1439 : Done EdenMoment.prices 1439 := ⟨Bundle0179.v7,pk1439,check1439⟩
theorem ready : Complete prices 1436 1440 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1436) (EdenMoment.single ok1437)) (EdenMoment.merge (EdenMoment.single ok1438) (EdenMoment.single ok1439)))
end TiltSeg0359
#print axioms TiltSeg0359.ready
