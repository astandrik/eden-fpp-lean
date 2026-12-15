import TiltDB
import TiltImport
import Zone0808
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1617

private noncomputable def pk6468 : Packet EdenMoment.prices 6468 Bundle0808.v4 :=
  witness% EdenMoment.prices 6468 Zone808.valid4 Bundle0808.v4
private theorem check6468 : test 6468 Bundle0808.v4 (EdenMoment.prices 6468) pk6468.result = true := by decide +kernel
theorem ok6468 : Done EdenMoment.prices 6468 := ⟨Bundle0808.v4,pk6468,check6468⟩

private noncomputable def pk6469 : Packet EdenMoment.prices 6469 Bundle0808.v5 :=
  witness% EdenMoment.prices 6469 Zone808.valid5 Bundle0808.v5
private theorem check6469 : test 6469 Bundle0808.v5 (EdenMoment.prices 6469) pk6469.result = true := by decide +kernel
theorem ok6469 : Done EdenMoment.prices 6469 := ⟨Bundle0808.v5,pk6469,check6469⟩

private noncomputable def pk6470 : Packet EdenMoment.prices 6470 Bundle0808.v6 :=
  witness% EdenMoment.prices 6470 Zone808.valid6 Bundle0808.v6
private theorem check6470 : test 6470 Bundle0808.v6 (EdenMoment.prices 6470) pk6470.result = true := by decide +kernel
theorem ok6470 : Done EdenMoment.prices 6470 := ⟨Bundle0808.v6,pk6470,check6470⟩

private noncomputable def pk6471 : Packet EdenMoment.prices 6471 Bundle0808.v7 :=
  witness% EdenMoment.prices 6471 Zone808.valid7 Bundle0808.v7
private theorem check6471 : test 6471 Bundle0808.v7 (EdenMoment.prices 6471) pk6471.result = true := by decide +kernel
theorem ok6471 : Done EdenMoment.prices 6471 := ⟨Bundle0808.v7,pk6471,check6471⟩
theorem ready : Complete prices 6468 6472 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6468) (EdenMoment.single ok6469)) (EdenMoment.merge (EdenMoment.single ok6470) (EdenMoment.single ok6471)))
end TiltSeg1617
#print axioms TiltSeg1617.ready
