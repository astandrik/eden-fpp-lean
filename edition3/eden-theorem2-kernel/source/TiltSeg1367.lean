import TiltDB
import TiltImport
import Zone0683
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1367

private noncomputable def pk5468 : Packet EdenMoment.prices 5468 Bundle0683.v4 :=
  witness% EdenMoment.prices 5468 Zone683.valid4 Bundle0683.v4
private theorem check5468 : test 5468 Bundle0683.v4 (EdenMoment.prices 5468) pk5468.result = true := by decide +kernel
theorem ok5468 : Done EdenMoment.prices 5468 := ⟨Bundle0683.v4,pk5468,check5468⟩

private noncomputable def pk5469 : Packet EdenMoment.prices 5469 Bundle0683.v5 :=
  witness% EdenMoment.prices 5469 Zone683.valid5 Bundle0683.v5
private theorem check5469 : test 5469 Bundle0683.v5 (EdenMoment.prices 5469) pk5469.result = true := by decide +kernel
theorem ok5469 : Done EdenMoment.prices 5469 := ⟨Bundle0683.v5,pk5469,check5469⟩

private noncomputable def pk5470 : Packet EdenMoment.prices 5470 Bundle0683.v6 :=
  witness% EdenMoment.prices 5470 Zone683.valid6 Bundle0683.v6
private theorem check5470 : test 5470 Bundle0683.v6 (EdenMoment.prices 5470) pk5470.result = true := by decide +kernel
theorem ok5470 : Done EdenMoment.prices 5470 := ⟨Bundle0683.v6,pk5470,check5470⟩

private noncomputable def pk5471 : Packet EdenMoment.prices 5471 Bundle0683.v7 :=
  witness% EdenMoment.prices 5471 Zone683.valid7 Bundle0683.v7
private theorem check5471 : test 5471 Bundle0683.v7 (EdenMoment.prices 5471) pk5471.result = true := by decide +kernel
theorem ok5471 : Done EdenMoment.prices 5471 := ⟨Bundle0683.v7,pk5471,check5471⟩
theorem ready : Complete prices 5468 5472 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5468) (EdenMoment.single ok5469)) (EdenMoment.merge (EdenMoment.single ok5470) (EdenMoment.single ok5471)))
end TiltSeg1367
#print axioms TiltSeg1367.ready
