import TiltDB
import TiltImport
import Zone0170
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0341

private noncomputable def pk1364 : Packet EdenMoment.prices 1364 Bundle0170.v4 :=
  witness% EdenMoment.prices 1364 Zone170.valid4 Bundle0170.v4
private theorem check1364 : test 1364 Bundle0170.v4 (EdenMoment.prices 1364) pk1364.result = true := by decide +kernel
theorem ok1364 : Done EdenMoment.prices 1364 := ⟨Bundle0170.v4,pk1364,check1364⟩

private noncomputable def pk1365 : Packet EdenMoment.prices 1365 Bundle0170.v5 :=
  witness% EdenMoment.prices 1365 Zone170.valid5 Bundle0170.v5
private theorem check1365 : test 1365 Bundle0170.v5 (EdenMoment.prices 1365) pk1365.result = true := by decide +kernel
theorem ok1365 : Done EdenMoment.prices 1365 := ⟨Bundle0170.v5,pk1365,check1365⟩

private noncomputable def pk1366 : Packet EdenMoment.prices 1366 Bundle0170.v6 :=
  witness% EdenMoment.prices 1366 Zone170.valid6 Bundle0170.v6
private theorem check1366 : test 1366 Bundle0170.v6 (EdenMoment.prices 1366) pk1366.result = true := by decide +kernel
theorem ok1366 : Done EdenMoment.prices 1366 := ⟨Bundle0170.v6,pk1366,check1366⟩

private noncomputable def pk1367 : Packet EdenMoment.prices 1367 Bundle0170.v7 :=
  witness% EdenMoment.prices 1367 Zone170.valid7 Bundle0170.v7
private theorem check1367 : test 1367 Bundle0170.v7 (EdenMoment.prices 1367) pk1367.result = true := by decide +kernel
theorem ok1367 : Done EdenMoment.prices 1367 := ⟨Bundle0170.v7,pk1367,check1367⟩
theorem ready : Complete prices 1364 1368 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1364) (EdenMoment.single ok1365)) (EdenMoment.merge (EdenMoment.single ok1366) (EdenMoment.single ok1367)))
end TiltSeg0341
#print axioms TiltSeg0341.ready
