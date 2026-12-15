import TiltDB
import TiltImport
import Zone0477
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0955

private noncomputable def pk3820 : Packet EdenMoment.prices 3820 Bundle0477.v4 :=
  witness% EdenMoment.prices 3820 Zone477.valid4 Bundle0477.v4
private theorem check3820 : test 3820 Bundle0477.v4 (EdenMoment.prices 3820) pk3820.result = true := by decide +kernel
theorem ok3820 : Done EdenMoment.prices 3820 := ⟨Bundle0477.v4,pk3820,check3820⟩

private noncomputable def pk3821 : Packet EdenMoment.prices 3821 Bundle0477.v5 :=
  witness% EdenMoment.prices 3821 Zone477.valid5 Bundle0477.v5
private theorem check3821 : test 3821 Bundle0477.v5 (EdenMoment.prices 3821) pk3821.result = true := by decide +kernel
theorem ok3821 : Done EdenMoment.prices 3821 := ⟨Bundle0477.v5,pk3821,check3821⟩

private noncomputable def pk3822 : Packet EdenMoment.prices 3822 Bundle0477.v6 :=
  witness% EdenMoment.prices 3822 Zone477.valid6 Bundle0477.v6
private theorem check3822 : test 3822 Bundle0477.v6 (EdenMoment.prices 3822) pk3822.result = true := by decide +kernel
theorem ok3822 : Done EdenMoment.prices 3822 := ⟨Bundle0477.v6,pk3822,check3822⟩

private noncomputable def pk3823 : Packet EdenMoment.prices 3823 Bundle0477.v7 :=
  witness% EdenMoment.prices 3823 Zone477.valid7 Bundle0477.v7
private theorem check3823 : test 3823 Bundle0477.v7 (EdenMoment.prices 3823) pk3823.result = true := by decide +kernel
theorem ok3823 : Done EdenMoment.prices 3823 := ⟨Bundle0477.v7,pk3823,check3823⟩
theorem ready : Complete prices 3820 3824 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3820) (EdenMoment.single ok3821)) (EdenMoment.merge (EdenMoment.single ok3822) (EdenMoment.single ok3823)))
end TiltSeg0955
#print axioms TiltSeg0955.ready
