import TiltDB
import TiltImport
import Zone0433
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0867

private noncomputable def pk3468 : Packet EdenMoment.prices 3468 Bundle0433.v4 :=
  witness% EdenMoment.prices 3468 Zone433.valid4 Bundle0433.v4
private theorem check3468 : test 3468 Bundle0433.v4 (EdenMoment.prices 3468) pk3468.result = true := by decide +kernel
theorem ok3468 : Done EdenMoment.prices 3468 := ⟨Bundle0433.v4,pk3468,check3468⟩

private noncomputable def pk3469 : Packet EdenMoment.prices 3469 Bundle0433.v5 :=
  witness% EdenMoment.prices 3469 Zone433.valid5 Bundle0433.v5
private theorem check3469 : test 3469 Bundle0433.v5 (EdenMoment.prices 3469) pk3469.result = true := by decide +kernel
theorem ok3469 : Done EdenMoment.prices 3469 := ⟨Bundle0433.v5,pk3469,check3469⟩

private noncomputable def pk3470 : Packet EdenMoment.prices 3470 Bundle0433.v6 :=
  witness% EdenMoment.prices 3470 Zone433.valid6 Bundle0433.v6
private theorem check3470 : test 3470 Bundle0433.v6 (EdenMoment.prices 3470) pk3470.result = true := by decide +kernel
theorem ok3470 : Done EdenMoment.prices 3470 := ⟨Bundle0433.v6,pk3470,check3470⟩

private noncomputable def pk3471 : Packet EdenMoment.prices 3471 Bundle0433.v7 :=
  witness% EdenMoment.prices 3471 Zone433.valid7 Bundle0433.v7
private theorem check3471 : test 3471 Bundle0433.v7 (EdenMoment.prices 3471) pk3471.result = true := by decide +kernel
theorem ok3471 : Done EdenMoment.prices 3471 := ⟨Bundle0433.v7,pk3471,check3471⟩
theorem ready : Complete prices 3468 3472 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3468) (EdenMoment.single ok3469)) (EdenMoment.merge (EdenMoment.single ok3470) (EdenMoment.single ok3471)))
end TiltSeg0867
#print axioms TiltSeg0867.ready
