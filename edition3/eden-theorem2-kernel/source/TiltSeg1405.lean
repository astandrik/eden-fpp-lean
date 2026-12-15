import TiltDB
import TiltImport
import Zone0702
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1405

private noncomputable def pk5620 : Packet EdenMoment.prices 5620 Bundle0702.v4 :=
  witness% EdenMoment.prices 5620 Zone702.valid4 Bundle0702.v4
private theorem check5620 : test 5620 Bundle0702.v4 (EdenMoment.prices 5620) pk5620.result = true := by decide +kernel
theorem ok5620 : Done EdenMoment.prices 5620 := ⟨Bundle0702.v4,pk5620,check5620⟩

private noncomputable def pk5621 : Packet EdenMoment.prices 5621 Bundle0702.v5 :=
  witness% EdenMoment.prices 5621 Zone702.valid5 Bundle0702.v5
private theorem check5621 : test 5621 Bundle0702.v5 (EdenMoment.prices 5621) pk5621.result = true := by decide +kernel
theorem ok5621 : Done EdenMoment.prices 5621 := ⟨Bundle0702.v5,pk5621,check5621⟩

private noncomputable def pk5622 : Packet EdenMoment.prices 5622 Bundle0702.v6 :=
  witness% EdenMoment.prices 5622 Zone702.valid6 Bundle0702.v6
private theorem check5622 : test 5622 Bundle0702.v6 (EdenMoment.prices 5622) pk5622.result = true := by decide +kernel
theorem ok5622 : Done EdenMoment.prices 5622 := ⟨Bundle0702.v6,pk5622,check5622⟩

private noncomputable def pk5623 : Packet EdenMoment.prices 5623 Bundle0702.v7 :=
  witness% EdenMoment.prices 5623 Zone702.valid7 Bundle0702.v7
private theorem check5623 : test 5623 Bundle0702.v7 (EdenMoment.prices 5623) pk5623.result = true := by decide +kernel
theorem ok5623 : Done EdenMoment.prices 5623 := ⟨Bundle0702.v7,pk5623,check5623⟩
theorem ready : Complete prices 5620 5624 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5620) (EdenMoment.single ok5621)) (EdenMoment.merge (EdenMoment.single ok5622) (EdenMoment.single ok5623)))
end TiltSeg1405
#print axioms TiltSeg1405.ready
