import TiltDB
import TiltImport
import Zone0602
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1205

private noncomputable def pk4820 : Packet EdenMoment.prices 4820 Bundle0602.v4 :=
  witness% EdenMoment.prices 4820 Zone602.valid4 Bundle0602.v4
private theorem check4820 : test 4820 Bundle0602.v4 (EdenMoment.prices 4820) pk4820.result = true := by decide +kernel
theorem ok4820 : Done EdenMoment.prices 4820 := ⟨Bundle0602.v4,pk4820,check4820⟩

private noncomputable def pk4821 : Packet EdenMoment.prices 4821 Bundle0602.v5 :=
  witness% EdenMoment.prices 4821 Zone602.valid5 Bundle0602.v5
private theorem check4821 : test 4821 Bundle0602.v5 (EdenMoment.prices 4821) pk4821.result = true := by decide +kernel
theorem ok4821 : Done EdenMoment.prices 4821 := ⟨Bundle0602.v5,pk4821,check4821⟩

private noncomputable def pk4822 : Packet EdenMoment.prices 4822 Bundle0602.v6 :=
  witness% EdenMoment.prices 4822 Zone602.valid6 Bundle0602.v6
private theorem check4822 : test 4822 Bundle0602.v6 (EdenMoment.prices 4822) pk4822.result = true := by decide +kernel
theorem ok4822 : Done EdenMoment.prices 4822 := ⟨Bundle0602.v6,pk4822,check4822⟩

private noncomputable def pk4823 : Packet EdenMoment.prices 4823 Bundle0602.v7 :=
  witness% EdenMoment.prices 4823 Zone602.valid7 Bundle0602.v7
private theorem check4823 : test 4823 Bundle0602.v7 (EdenMoment.prices 4823) pk4823.result = true := by decide +kernel
theorem ok4823 : Done EdenMoment.prices 4823 := ⟨Bundle0602.v7,pk4823,check4823⟩
theorem ready : Complete prices 4820 4824 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4820) (EdenMoment.single ok4821)) (EdenMoment.merge (EdenMoment.single ok4822) (EdenMoment.single ok4823)))
end TiltSeg1205
#print axioms TiltSeg1205.ready
