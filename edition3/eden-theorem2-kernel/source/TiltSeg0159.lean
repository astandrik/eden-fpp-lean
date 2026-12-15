import TiltDB
import TiltImport
import Zone0079
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0159

private noncomputable def pk636 : Packet EdenMoment.prices 636 Bundle0079.v4 :=
  witness% EdenMoment.prices 636 Zone79.valid4 Bundle0079.v4
private theorem check636 : test 636 Bundle0079.v4 (EdenMoment.prices 636) pk636.result = true := by decide +kernel
theorem ok636 : Done EdenMoment.prices 636 := ⟨Bundle0079.v4,pk636,check636⟩

private noncomputable def pk637 : Packet EdenMoment.prices 637 Bundle0079.v5 :=
  witness% EdenMoment.prices 637 Zone79.valid5 Bundle0079.v5
private theorem check637 : test 637 Bundle0079.v5 (EdenMoment.prices 637) pk637.result = true := by decide +kernel
theorem ok637 : Done EdenMoment.prices 637 := ⟨Bundle0079.v5,pk637,check637⟩

private noncomputable def pk638 : Packet EdenMoment.prices 638 Bundle0079.v6 :=
  witness% EdenMoment.prices 638 Zone79.valid6 Bundle0079.v6
private theorem check638 : test 638 Bundle0079.v6 (EdenMoment.prices 638) pk638.result = true := by decide +kernel
theorem ok638 : Done EdenMoment.prices 638 := ⟨Bundle0079.v6,pk638,check638⟩

private noncomputable def pk639 : Packet EdenMoment.prices 639 Bundle0079.v7 :=
  witness% EdenMoment.prices 639 Zone79.valid7 Bundle0079.v7
private theorem check639 : test 639 Bundle0079.v7 (EdenMoment.prices 639) pk639.result = true := by decide +kernel
theorem ok639 : Done EdenMoment.prices 639 := ⟨Bundle0079.v7,pk639,check639⟩
theorem ready : Complete prices 636 640 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok636) (EdenMoment.single ok637)) (EdenMoment.merge (EdenMoment.single ok638) (EdenMoment.single ok639)))
end TiltSeg0159
#print axioms TiltSeg0159.ready
