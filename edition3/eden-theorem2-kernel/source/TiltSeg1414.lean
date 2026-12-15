import TiltDB
import TiltImport
import Zone0707
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1414

private noncomputable def pk5656 : Packet EdenMoment.prices 5656 Bundle0707.v0 :=
  witness% EdenMoment.prices 5656 Zone707.valid0 Bundle0707.v0
private theorem check5656 : test 5656 Bundle0707.v0 (EdenMoment.prices 5656) pk5656.result = true := by decide +kernel
theorem ok5656 : Done EdenMoment.prices 5656 := ⟨Bundle0707.v0,pk5656,check5656⟩

private noncomputable def pk5657 : Packet EdenMoment.prices 5657 Bundle0707.v1 :=
  witness% EdenMoment.prices 5657 Zone707.valid1 Bundle0707.v1
private theorem check5657 : test 5657 Bundle0707.v1 (EdenMoment.prices 5657) pk5657.result = true := by decide +kernel
theorem ok5657 : Done EdenMoment.prices 5657 := ⟨Bundle0707.v1,pk5657,check5657⟩

private noncomputable def pk5658 : Packet EdenMoment.prices 5658 Bundle0707.v2 :=
  witness% EdenMoment.prices 5658 Zone707.valid2 Bundle0707.v2
private theorem check5658 : test 5658 Bundle0707.v2 (EdenMoment.prices 5658) pk5658.result = true := by decide +kernel
theorem ok5658 : Done EdenMoment.prices 5658 := ⟨Bundle0707.v2,pk5658,check5658⟩

private noncomputable def pk5659 : Packet EdenMoment.prices 5659 Bundle0707.v3 :=
  witness% EdenMoment.prices 5659 Zone707.valid3 Bundle0707.v3
private theorem check5659 : test 5659 Bundle0707.v3 (EdenMoment.prices 5659) pk5659.result = true := by decide +kernel
theorem ok5659 : Done EdenMoment.prices 5659 := ⟨Bundle0707.v3,pk5659,check5659⟩
theorem ready : Complete prices 5656 5660 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5656) (EdenMoment.single ok5657)) (EdenMoment.merge (EdenMoment.single ok5658) (EdenMoment.single ok5659)))
end TiltSeg1414
#print axioms TiltSeg1414.ready
