import TiltDB
import TiltImport
import Zone0295
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0591

private noncomputable def pk2364 : Packet EdenMoment.prices 2364 Bundle0295.v4 :=
  witness% EdenMoment.prices 2364 Zone295.valid4 Bundle0295.v4
private theorem check2364 : test 2364 Bundle0295.v4 (EdenMoment.prices 2364) pk2364.result = true := by decide +kernel
theorem ok2364 : Done EdenMoment.prices 2364 := ⟨Bundle0295.v4,pk2364,check2364⟩

private noncomputable def pk2365 : Packet EdenMoment.prices 2365 Bundle0295.v5 :=
  witness% EdenMoment.prices 2365 Zone295.valid5 Bundle0295.v5
private theorem check2365 : test 2365 Bundle0295.v5 (EdenMoment.prices 2365) pk2365.result = true := by decide +kernel
theorem ok2365 : Done EdenMoment.prices 2365 := ⟨Bundle0295.v5,pk2365,check2365⟩

private noncomputable def pk2366 : Packet EdenMoment.prices 2366 Bundle0295.v6 :=
  witness% EdenMoment.prices 2366 Zone295.valid6 Bundle0295.v6
private theorem check2366 : test 2366 Bundle0295.v6 (EdenMoment.prices 2366) pk2366.result = true := by decide +kernel
theorem ok2366 : Done EdenMoment.prices 2366 := ⟨Bundle0295.v6,pk2366,check2366⟩

private noncomputable def pk2367 : Packet EdenMoment.prices 2367 Bundle0295.v7 :=
  witness% EdenMoment.prices 2367 Zone295.valid7 Bundle0295.v7
private theorem check2367 : test 2367 Bundle0295.v7 (EdenMoment.prices 2367) pk2367.result = true := by decide +kernel
theorem ok2367 : Done EdenMoment.prices 2367 := ⟨Bundle0295.v7,pk2367,check2367⟩
theorem ready : Complete prices 2364 2368 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2364) (EdenMoment.single ok2365)) (EdenMoment.merge (EdenMoment.single ok2366) (EdenMoment.single ok2367)))
end TiltSeg0591
#print axioms TiltSeg0591.ready
