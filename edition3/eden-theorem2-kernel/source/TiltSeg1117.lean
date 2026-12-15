import TiltDB
import TiltImport
import Zone0558
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1117

private noncomputable def pk4468 : Packet EdenMoment.prices 4468 Bundle0558.v4 :=
  witness% EdenMoment.prices 4468 Zone558.valid4 Bundle0558.v4
private theorem check4468 : test 4468 Bundle0558.v4 (EdenMoment.prices 4468) pk4468.result = true := by decide +kernel
theorem ok4468 : Done EdenMoment.prices 4468 := ⟨Bundle0558.v4,pk4468,check4468⟩

private noncomputable def pk4469 : Packet EdenMoment.prices 4469 Bundle0558.v5 :=
  witness% EdenMoment.prices 4469 Zone558.valid5 Bundle0558.v5
private theorem check4469 : test 4469 Bundle0558.v5 (EdenMoment.prices 4469) pk4469.result = true := by decide +kernel
theorem ok4469 : Done EdenMoment.prices 4469 := ⟨Bundle0558.v5,pk4469,check4469⟩

private noncomputable def pk4470 : Packet EdenMoment.prices 4470 Bundle0558.v6 :=
  witness% EdenMoment.prices 4470 Zone558.valid6 Bundle0558.v6
private theorem check4470 : test 4470 Bundle0558.v6 (EdenMoment.prices 4470) pk4470.result = true := by decide +kernel
theorem ok4470 : Done EdenMoment.prices 4470 := ⟨Bundle0558.v6,pk4470,check4470⟩

private noncomputable def pk4471 : Packet EdenMoment.prices 4471 Bundle0558.v7 :=
  witness% EdenMoment.prices 4471 Zone558.valid7 Bundle0558.v7
private theorem check4471 : test 4471 Bundle0558.v7 (EdenMoment.prices 4471) pk4471.result = true := by decide +kernel
theorem ok4471 : Done EdenMoment.prices 4471 := ⟨Bundle0558.v7,pk4471,check4471⟩
theorem ready : Complete prices 4468 4472 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4468) (EdenMoment.single ok4469)) (EdenMoment.merge (EdenMoment.single ok4470) (EdenMoment.single ok4471)))
end TiltSeg1117
#print axioms TiltSeg1117.ready
