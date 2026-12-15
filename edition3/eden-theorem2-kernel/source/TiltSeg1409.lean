import TiltDB
import TiltImport
import Zone0704
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1409

private noncomputable def pk5636 : Packet EdenMoment.prices 5636 Bundle0704.v4 :=
  witness% EdenMoment.prices 5636 Zone704.valid4 Bundle0704.v4
private theorem check5636 : test 5636 Bundle0704.v4 (EdenMoment.prices 5636) pk5636.result = true := by decide +kernel
theorem ok5636 : Done EdenMoment.prices 5636 := ⟨Bundle0704.v4,pk5636,check5636⟩

private noncomputable def pk5637 : Packet EdenMoment.prices 5637 Bundle0704.v5 :=
  witness% EdenMoment.prices 5637 Zone704.valid5 Bundle0704.v5
private theorem check5637 : test 5637 Bundle0704.v5 (EdenMoment.prices 5637) pk5637.result = true := by decide +kernel
theorem ok5637 : Done EdenMoment.prices 5637 := ⟨Bundle0704.v5,pk5637,check5637⟩

private noncomputable def pk5638 : Packet EdenMoment.prices 5638 Bundle0704.v6 :=
  witness% EdenMoment.prices 5638 Zone704.valid6 Bundle0704.v6
private theorem check5638 : test 5638 Bundle0704.v6 (EdenMoment.prices 5638) pk5638.result = true := by decide +kernel
theorem ok5638 : Done EdenMoment.prices 5638 := ⟨Bundle0704.v6,pk5638,check5638⟩

private noncomputable def pk5639 : Packet EdenMoment.prices 5639 Bundle0704.v7 :=
  witness% EdenMoment.prices 5639 Zone704.valid7 Bundle0704.v7
private theorem check5639 : test 5639 Bundle0704.v7 (EdenMoment.prices 5639) pk5639.result = true := by decide +kernel
theorem ok5639 : Done EdenMoment.prices 5639 := ⟨Bundle0704.v7,pk5639,check5639⟩
theorem ready : Complete prices 5636 5640 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5636) (EdenMoment.single ok5637)) (EdenMoment.merge (EdenMoment.single ok5638) (EdenMoment.single ok5639)))
end TiltSeg1409
#print axioms TiltSeg1409.ready
