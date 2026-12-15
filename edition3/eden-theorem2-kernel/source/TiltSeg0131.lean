import TiltDB
import TiltImport
import Zone0065
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0131

private noncomputable def pk524 : Packet EdenMoment.prices 524 Bundle0065.v4 :=
  witness% EdenMoment.prices 524 Zone65.valid4 Bundle0065.v4
private theorem check524 : test 524 Bundle0065.v4 (EdenMoment.prices 524) pk524.result = true := by decide +kernel
theorem ok524 : Done EdenMoment.prices 524 := ⟨Bundle0065.v4,pk524,check524⟩

private noncomputable def pk525 : Packet EdenMoment.prices 525 Bundle0065.v5 :=
  witness% EdenMoment.prices 525 Zone65.valid5 Bundle0065.v5
private theorem check525 : test 525 Bundle0065.v5 (EdenMoment.prices 525) pk525.result = true := by decide +kernel
theorem ok525 : Done EdenMoment.prices 525 := ⟨Bundle0065.v5,pk525,check525⟩

private noncomputable def pk526 : Packet EdenMoment.prices 526 Bundle0065.v6 :=
  witness% EdenMoment.prices 526 Zone65.valid6 Bundle0065.v6
private theorem check526 : test 526 Bundle0065.v6 (EdenMoment.prices 526) pk526.result = true := by decide +kernel
theorem ok526 : Done EdenMoment.prices 526 := ⟨Bundle0065.v6,pk526,check526⟩

private noncomputable def pk527 : Packet EdenMoment.prices 527 Bundle0065.v7 :=
  witness% EdenMoment.prices 527 Zone65.valid7 Bundle0065.v7
private theorem check527 : test 527 Bundle0065.v7 (EdenMoment.prices 527) pk527.result = true := by decide +kernel
theorem ok527 : Done EdenMoment.prices 527 := ⟨Bundle0065.v7,pk527,check527⟩
theorem ready : Complete prices 524 528 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok524) (EdenMoment.single ok525)) (EdenMoment.merge (EdenMoment.single ok526) (EdenMoment.single ok527)))
end TiltSeg0131
#print axioms TiltSeg0131.ready
