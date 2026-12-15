import TiltDB
import TiltImport
import Zone0102
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0205

private noncomputable def pk820 : Packet EdenMoment.prices 820 Bundle0102.v4 :=
  witness% EdenMoment.prices 820 Zone102.valid4 Bundle0102.v4
private theorem check820 : test 820 Bundle0102.v4 (EdenMoment.prices 820) pk820.result = true := by decide +kernel
theorem ok820 : Done EdenMoment.prices 820 := ⟨Bundle0102.v4,pk820,check820⟩

private noncomputable def pk821 : Packet EdenMoment.prices 821 Bundle0102.v5 :=
  witness% EdenMoment.prices 821 Zone102.valid5 Bundle0102.v5
private theorem check821 : test 821 Bundle0102.v5 (EdenMoment.prices 821) pk821.result = true := by decide +kernel
theorem ok821 : Done EdenMoment.prices 821 := ⟨Bundle0102.v5,pk821,check821⟩

private noncomputable def pk822 : Packet EdenMoment.prices 822 Bundle0102.v6 :=
  witness% EdenMoment.prices 822 Zone102.valid6 Bundle0102.v6
private theorem check822 : test 822 Bundle0102.v6 (EdenMoment.prices 822) pk822.result = true := by decide +kernel
theorem ok822 : Done EdenMoment.prices 822 := ⟨Bundle0102.v6,pk822,check822⟩

private noncomputable def pk823 : Packet EdenMoment.prices 823 Bundle0102.v7 :=
  witness% EdenMoment.prices 823 Zone102.valid7 Bundle0102.v7
private theorem check823 : test 823 Bundle0102.v7 (EdenMoment.prices 823) pk823.result = true := by decide +kernel
theorem ok823 : Done EdenMoment.prices 823 := ⟨Bundle0102.v7,pk823,check823⟩
theorem ready : Complete prices 820 824 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok820) (EdenMoment.single ok821)) (EdenMoment.merge (EdenMoment.single ok822) (EdenMoment.single ok823)))
end TiltSeg0205
#print axioms TiltSeg0205.ready
