import TiltDB
import TiltImport
import Zone0454
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0909

private noncomputable def pk3636 : Packet EdenMoment.prices 3636 Bundle0454.v4 :=
  witness% EdenMoment.prices 3636 Zone454.valid4 Bundle0454.v4
private theorem check3636 : test 3636 Bundle0454.v4 (EdenMoment.prices 3636) pk3636.result = true := by decide +kernel
theorem ok3636 : Done EdenMoment.prices 3636 := ⟨Bundle0454.v4,pk3636,check3636⟩

private noncomputable def pk3637 : Packet EdenMoment.prices 3637 Bundle0454.v5 :=
  witness% EdenMoment.prices 3637 Zone454.valid5 Bundle0454.v5
private theorem check3637 : test 3637 Bundle0454.v5 (EdenMoment.prices 3637) pk3637.result = true := by decide +kernel
theorem ok3637 : Done EdenMoment.prices 3637 := ⟨Bundle0454.v5,pk3637,check3637⟩

private noncomputable def pk3638 : Packet EdenMoment.prices 3638 Bundle0454.v6 :=
  witness% EdenMoment.prices 3638 Zone454.valid6 Bundle0454.v6
private theorem check3638 : test 3638 Bundle0454.v6 (EdenMoment.prices 3638) pk3638.result = true := by decide +kernel
theorem ok3638 : Done EdenMoment.prices 3638 := ⟨Bundle0454.v6,pk3638,check3638⟩

private noncomputable def pk3639 : Packet EdenMoment.prices 3639 Bundle0454.v7 :=
  witness% EdenMoment.prices 3639 Zone454.valid7 Bundle0454.v7
private theorem check3639 : test 3639 Bundle0454.v7 (EdenMoment.prices 3639) pk3639.result = true := by decide +kernel
theorem ok3639 : Done EdenMoment.prices 3639 := ⟨Bundle0454.v7,pk3639,check3639⟩
theorem ready : Complete prices 3636 3640 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3636) (EdenMoment.single ok3637)) (EdenMoment.merge (EdenMoment.single ok3638) (EdenMoment.single ok3639)))
end TiltSeg0909
#print axioms TiltSeg0909.ready
