import TiltDB
import TiltImport
import Zone0061
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0122

private noncomputable def pk488 : Packet EdenMoment.prices 488 Bundle0061.v0 :=
  witness% EdenMoment.prices 488 Zone61.valid0 Bundle0061.v0
private theorem check488 : test 488 Bundle0061.v0 (EdenMoment.prices 488) pk488.result = true := by decide +kernel
theorem ok488 : Done EdenMoment.prices 488 := ⟨Bundle0061.v0,pk488,check488⟩

private noncomputable def pk489 : Packet EdenMoment.prices 489 Bundle0061.v1 :=
  witness% EdenMoment.prices 489 Zone61.valid1 Bundle0061.v1
private theorem check489 : test 489 Bundle0061.v1 (EdenMoment.prices 489) pk489.result = true := by decide +kernel
theorem ok489 : Done EdenMoment.prices 489 := ⟨Bundle0061.v1,pk489,check489⟩

private noncomputable def pk490 : Packet EdenMoment.prices 490 Bundle0061.v2 :=
  witness% EdenMoment.prices 490 Zone61.valid2 Bundle0061.v2
private theorem check490 : test 490 Bundle0061.v2 (EdenMoment.prices 490) pk490.result = true := by decide +kernel
theorem ok490 : Done EdenMoment.prices 490 := ⟨Bundle0061.v2,pk490,check490⟩

private noncomputable def pk491 : Packet EdenMoment.prices 491 Bundle0061.v3 :=
  witness% EdenMoment.prices 491 Zone61.valid3 Bundle0061.v3
private theorem check491 : test 491 Bundle0061.v3 (EdenMoment.prices 491) pk491.result = true := by decide +kernel
theorem ok491 : Done EdenMoment.prices 491 := ⟨Bundle0061.v3,pk491,check491⟩
theorem ready : Complete prices 488 492 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok488) (EdenMoment.single ok489)) (EdenMoment.merge (EdenMoment.single ok490) (EdenMoment.single ok491)))
end TiltSeg0122
#print axioms TiltSeg0122.ready
