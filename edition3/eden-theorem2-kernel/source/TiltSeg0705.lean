import TiltDB
import TiltImport
import Zone0352
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0705

private noncomputable def pk2820 : Packet EdenMoment.prices 2820 Bundle0352.v4 :=
  witness% EdenMoment.prices 2820 Zone352.valid4 Bundle0352.v4
private theorem check2820 : test 2820 Bundle0352.v4 (EdenMoment.prices 2820) pk2820.result = true := by decide +kernel
theorem ok2820 : Done EdenMoment.prices 2820 := ⟨Bundle0352.v4,pk2820,check2820⟩

private noncomputable def pk2821 : Packet EdenMoment.prices 2821 Bundle0352.v5 :=
  witness% EdenMoment.prices 2821 Zone352.valid5 Bundle0352.v5
private theorem check2821 : test 2821 Bundle0352.v5 (EdenMoment.prices 2821) pk2821.result = true := by decide +kernel
theorem ok2821 : Done EdenMoment.prices 2821 := ⟨Bundle0352.v5,pk2821,check2821⟩

private noncomputable def pk2822 : Packet EdenMoment.prices 2822 Bundle0352.v6 :=
  witness% EdenMoment.prices 2822 Zone352.valid6 Bundle0352.v6
private theorem check2822 : test 2822 Bundle0352.v6 (EdenMoment.prices 2822) pk2822.result = true := by decide +kernel
theorem ok2822 : Done EdenMoment.prices 2822 := ⟨Bundle0352.v6,pk2822,check2822⟩

private noncomputable def pk2823 : Packet EdenMoment.prices 2823 Bundle0352.v7 :=
  witness% EdenMoment.prices 2823 Zone352.valid7 Bundle0352.v7
private theorem check2823 : test 2823 Bundle0352.v7 (EdenMoment.prices 2823) pk2823.result = true := by decide +kernel
theorem ok2823 : Done EdenMoment.prices 2823 := ⟨Bundle0352.v7,pk2823,check2823⟩
theorem ready : Complete prices 2820 2824 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2820) (EdenMoment.single ok2821)) (EdenMoment.merge (EdenMoment.single ok2822) (EdenMoment.single ok2823)))
end TiltSeg0705
#print axioms TiltSeg0705.ready
