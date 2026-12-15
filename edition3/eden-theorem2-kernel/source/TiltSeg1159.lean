import TiltDB
import TiltImport
import Zone0579
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1159

private noncomputable def pk4636 : Packet EdenMoment.prices 4636 Bundle0579.v4 :=
  witness% EdenMoment.prices 4636 Zone579.valid4 Bundle0579.v4
private theorem check4636 : test 4636 Bundle0579.v4 (EdenMoment.prices 4636) pk4636.result = true := by decide +kernel
theorem ok4636 : Done EdenMoment.prices 4636 := ⟨Bundle0579.v4,pk4636,check4636⟩

private noncomputable def pk4637 : Packet EdenMoment.prices 4637 Bundle0579.v5 :=
  witness% EdenMoment.prices 4637 Zone579.valid5 Bundle0579.v5
private theorem check4637 : test 4637 Bundle0579.v5 (EdenMoment.prices 4637) pk4637.result = true := by decide +kernel
theorem ok4637 : Done EdenMoment.prices 4637 := ⟨Bundle0579.v5,pk4637,check4637⟩

private noncomputable def pk4638 : Packet EdenMoment.prices 4638 Bundle0579.v6 :=
  witness% EdenMoment.prices 4638 Zone579.valid6 Bundle0579.v6
private theorem check4638 : test 4638 Bundle0579.v6 (EdenMoment.prices 4638) pk4638.result = true := by decide +kernel
theorem ok4638 : Done EdenMoment.prices 4638 := ⟨Bundle0579.v6,pk4638,check4638⟩

private noncomputable def pk4639 : Packet EdenMoment.prices 4639 Bundle0579.v7 :=
  witness% EdenMoment.prices 4639 Zone579.valid7 Bundle0579.v7
private theorem check4639 : test 4639 Bundle0579.v7 (EdenMoment.prices 4639) pk4639.result = true := by decide +kernel
theorem ok4639 : Done EdenMoment.prices 4639 := ⟨Bundle0579.v7,pk4639,check4639⟩
theorem ready : Complete prices 4636 4640 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4636) (EdenMoment.single ok4637)) (EdenMoment.merge (EdenMoment.single ok4638) (EdenMoment.single ok4639)))
end TiltSeg1159
#print axioms TiltSeg1159.ready
