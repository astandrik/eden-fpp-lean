import TiltDB
import TiltImport
import Zone0795
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1591

private noncomputable def pk6364 : Packet EdenMoment.prices 6364 Bundle0795.v4 :=
  witness% EdenMoment.prices 6364 Zone795.valid4 Bundle0795.v4
private theorem check6364 : test 6364 Bundle0795.v4 (EdenMoment.prices 6364) pk6364.result = true := by decide +kernel
theorem ok6364 : Done EdenMoment.prices 6364 := ⟨Bundle0795.v4,pk6364,check6364⟩

private noncomputable def pk6365 : Packet EdenMoment.prices 6365 Bundle0795.v5 :=
  witness% EdenMoment.prices 6365 Zone795.valid5 Bundle0795.v5
private theorem check6365 : test 6365 Bundle0795.v5 (EdenMoment.prices 6365) pk6365.result = true := by decide +kernel
theorem ok6365 : Done EdenMoment.prices 6365 := ⟨Bundle0795.v5,pk6365,check6365⟩

private noncomputable def pk6366 : Packet EdenMoment.prices 6366 Bundle0795.v6 :=
  witness% EdenMoment.prices 6366 Zone795.valid6 Bundle0795.v6
private theorem check6366 : test 6366 Bundle0795.v6 (EdenMoment.prices 6366) pk6366.result = true := by decide +kernel
theorem ok6366 : Done EdenMoment.prices 6366 := ⟨Bundle0795.v6,pk6366,check6366⟩

private noncomputable def pk6367 : Packet EdenMoment.prices 6367 Bundle0795.v7 :=
  witness% EdenMoment.prices 6367 Zone795.valid7 Bundle0795.v7
private theorem check6367 : test 6367 Bundle0795.v7 (EdenMoment.prices 6367) pk6367.result = true := by decide +kernel
theorem ok6367 : Done EdenMoment.prices 6367 := ⟨Bundle0795.v7,pk6367,check6367⟩
theorem ready : Complete prices 6364 6368 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6364) (EdenMoment.single ok6365)) (EdenMoment.merge (EdenMoment.single ok6366) (EdenMoment.single ok6367)))
end TiltSeg1591
#print axioms TiltSeg1591.ready
