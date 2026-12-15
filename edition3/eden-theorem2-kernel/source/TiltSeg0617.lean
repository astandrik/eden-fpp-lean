import TiltDB
import TiltImport
import Zone0308
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0617

private noncomputable def pk2468 : Packet EdenMoment.prices 2468 Bundle0308.v4 :=
  witness% EdenMoment.prices 2468 Zone308.valid4 Bundle0308.v4
private theorem check2468 : test 2468 Bundle0308.v4 (EdenMoment.prices 2468) pk2468.result = true := by decide +kernel
theorem ok2468 : Done EdenMoment.prices 2468 := ⟨Bundle0308.v4,pk2468,check2468⟩

private noncomputable def pk2469 : Packet EdenMoment.prices 2469 Bundle0308.v5 :=
  witness% EdenMoment.prices 2469 Zone308.valid5 Bundle0308.v5
private theorem check2469 : test 2469 Bundle0308.v5 (EdenMoment.prices 2469) pk2469.result = true := by decide +kernel
theorem ok2469 : Done EdenMoment.prices 2469 := ⟨Bundle0308.v5,pk2469,check2469⟩

private noncomputable def pk2470 : Packet EdenMoment.prices 2470 Bundle0308.v6 :=
  witness% EdenMoment.prices 2470 Zone308.valid6 Bundle0308.v6
private theorem check2470 : test 2470 Bundle0308.v6 (EdenMoment.prices 2470) pk2470.result = true := by decide +kernel
theorem ok2470 : Done EdenMoment.prices 2470 := ⟨Bundle0308.v6,pk2470,check2470⟩

private noncomputable def pk2471 : Packet EdenMoment.prices 2471 Bundle0308.v7 :=
  witness% EdenMoment.prices 2471 Zone308.valid7 Bundle0308.v7
private theorem check2471 : test 2471 Bundle0308.v7 (EdenMoment.prices 2471) pk2471.result = true := by decide +kernel
theorem ok2471 : Done EdenMoment.prices 2471 := ⟨Bundle0308.v7,pk2471,check2471⟩
theorem ready : Complete prices 2468 2472 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2468) (EdenMoment.single ok2469)) (EdenMoment.merge (EdenMoment.single ok2470) (EdenMoment.single ok2471)))
end TiltSeg0617
#print axioms TiltSeg0617.ready
