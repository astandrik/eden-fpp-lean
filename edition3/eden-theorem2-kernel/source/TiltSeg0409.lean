import TiltDB
import TiltImport
import Zone0204
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0409

private noncomputable def pk1636 : Packet EdenMoment.prices 1636 Bundle0204.v4 :=
  witness% EdenMoment.prices 1636 Zone204.valid4 Bundle0204.v4
private theorem check1636 : test 1636 Bundle0204.v4 (EdenMoment.prices 1636) pk1636.result = true := by decide +kernel
theorem ok1636 : Done EdenMoment.prices 1636 := ⟨Bundle0204.v4,pk1636,check1636⟩

private noncomputable def pk1637 : Packet EdenMoment.prices 1637 Bundle0204.v5 :=
  witness% EdenMoment.prices 1637 Zone204.valid5 Bundle0204.v5
private theorem check1637 : test 1637 Bundle0204.v5 (EdenMoment.prices 1637) pk1637.result = true := by decide +kernel
theorem ok1637 : Done EdenMoment.prices 1637 := ⟨Bundle0204.v5,pk1637,check1637⟩

private noncomputable def pk1638 : Packet EdenMoment.prices 1638 Bundle0204.v6 :=
  witness% EdenMoment.prices 1638 Zone204.valid6 Bundle0204.v6
private theorem check1638 : test 1638 Bundle0204.v6 (EdenMoment.prices 1638) pk1638.result = true := by decide +kernel
theorem ok1638 : Done EdenMoment.prices 1638 := ⟨Bundle0204.v6,pk1638,check1638⟩

private noncomputable def pk1639 : Packet EdenMoment.prices 1639 Bundle0204.v7 :=
  witness% EdenMoment.prices 1639 Zone204.valid7 Bundle0204.v7
private theorem check1639 : test 1639 Bundle0204.v7 (EdenMoment.prices 1639) pk1639.result = true := by decide +kernel
theorem ok1639 : Done EdenMoment.prices 1639 := ⟨Bundle0204.v7,pk1639,check1639⟩
theorem ready : Complete prices 1636 1640 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1636) (EdenMoment.single ok1637)) (EdenMoment.merge (EdenMoment.single ok1638) (EdenMoment.single ok1639)))
end TiltSeg0409
#print axioms TiltSeg0409.ready
