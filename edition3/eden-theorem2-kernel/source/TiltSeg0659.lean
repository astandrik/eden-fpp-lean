import TiltDB
import TiltImport
import Zone0329
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0659

private noncomputable def pk2636 : Packet EdenMoment.prices 2636 Bundle0329.v4 :=
  witness% EdenMoment.prices 2636 Zone329.valid4 Bundle0329.v4
private theorem check2636 : test 2636 Bundle0329.v4 (EdenMoment.prices 2636) pk2636.result = true := by decide +kernel
theorem ok2636 : Done EdenMoment.prices 2636 := ⟨Bundle0329.v4,pk2636,check2636⟩

private noncomputable def pk2637 : Packet EdenMoment.prices 2637 Bundle0329.v5 :=
  witness% EdenMoment.prices 2637 Zone329.valid5 Bundle0329.v5
private theorem check2637 : test 2637 Bundle0329.v5 (EdenMoment.prices 2637) pk2637.result = true := by decide +kernel
theorem ok2637 : Done EdenMoment.prices 2637 := ⟨Bundle0329.v5,pk2637,check2637⟩

private noncomputable def pk2638 : Packet EdenMoment.prices 2638 Bundle0329.v6 :=
  witness% EdenMoment.prices 2638 Zone329.valid6 Bundle0329.v6
private theorem check2638 : test 2638 Bundle0329.v6 (EdenMoment.prices 2638) pk2638.result = true := by decide +kernel
theorem ok2638 : Done EdenMoment.prices 2638 := ⟨Bundle0329.v6,pk2638,check2638⟩

private noncomputable def pk2639 : Packet EdenMoment.prices 2639 Bundle0329.v7 :=
  witness% EdenMoment.prices 2639 Zone329.valid7 Bundle0329.v7
private theorem check2639 : test 2639 Bundle0329.v7 (EdenMoment.prices 2639) pk2639.result = true := by decide +kernel
theorem ok2639 : Done EdenMoment.prices 2639 := ⟨Bundle0329.v7,pk2639,check2639⟩
theorem ready : Complete prices 2636 2640 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2636) (EdenMoment.single ok2637)) (EdenMoment.merge (EdenMoment.single ok2638) (EdenMoment.single ok2639)))
end TiltSeg0659
#print axioms TiltSeg0659.ready
