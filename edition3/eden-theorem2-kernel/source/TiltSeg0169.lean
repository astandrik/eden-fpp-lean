import TiltDB
import TiltImport
import Zone0084
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0169

private noncomputable def pk676 : Packet EdenMoment.prices 676 Bundle0084.v4 :=
  witness% EdenMoment.prices 676 Zone84.valid4 Bundle0084.v4
private theorem check676 : test 676 Bundle0084.v4 (EdenMoment.prices 676) pk676.result = true := by decide +kernel
theorem ok676 : Done EdenMoment.prices 676 := ⟨Bundle0084.v4,pk676,check676⟩

private noncomputable def pk677 : Packet EdenMoment.prices 677 Bundle0084.v5 :=
  witness% EdenMoment.prices 677 Zone84.valid5 Bundle0084.v5
private theorem check677 : test 677 Bundle0084.v5 (EdenMoment.prices 677) pk677.result = true := by decide +kernel
theorem ok677 : Done EdenMoment.prices 677 := ⟨Bundle0084.v5,pk677,check677⟩

private noncomputable def pk678 : Packet EdenMoment.prices 678 Bundle0084.v6 :=
  witness% EdenMoment.prices 678 Zone84.valid6 Bundle0084.v6
private theorem check678 : test 678 Bundle0084.v6 (EdenMoment.prices 678) pk678.result = true := by decide +kernel
theorem ok678 : Done EdenMoment.prices 678 := ⟨Bundle0084.v6,pk678,check678⟩

private noncomputable def pk679 : Packet EdenMoment.prices 679 Bundle0084.v7 :=
  witness% EdenMoment.prices 679 Zone84.valid7 Bundle0084.v7
private theorem check679 : test 679 Bundle0084.v7 (EdenMoment.prices 679) pk679.result = true := by decide +kernel
theorem ok679 : Done EdenMoment.prices 679 := ⟨Bundle0084.v7,pk679,check679⟩
theorem ready : Complete prices 676 680 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok676) (EdenMoment.single ok677)) (EdenMoment.merge (EdenMoment.single ok678) (EdenMoment.single ok679)))
end TiltSeg0169
#print axioms TiltSeg0169.ready
