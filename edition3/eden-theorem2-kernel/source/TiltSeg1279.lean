import TiltDB
import TiltImport
import Zone0639
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1279

private noncomputable def pk5116 : Packet EdenMoment.prices 5116 Bundle0639.v4 :=
  witness% EdenMoment.prices 5116 Zone639.valid4 Bundle0639.v4
private theorem check5116 : test 5116 Bundle0639.v4 (EdenMoment.prices 5116) pk5116.result = true := by decide +kernel
theorem ok5116 : Done EdenMoment.prices 5116 := ⟨Bundle0639.v4,pk5116,check5116⟩

private noncomputable def pk5117 : Packet EdenMoment.prices 5117 Bundle0639.v5 :=
  witness% EdenMoment.prices 5117 Zone639.valid5 Bundle0639.v5
private theorem check5117 : test 5117 Bundle0639.v5 (EdenMoment.prices 5117) pk5117.result = true := by decide +kernel
theorem ok5117 : Done EdenMoment.prices 5117 := ⟨Bundle0639.v5,pk5117,check5117⟩

private noncomputable def pk5118 : Packet EdenMoment.prices 5118 Bundle0639.v6 :=
  witness% EdenMoment.prices 5118 Zone639.valid6 Bundle0639.v6
private theorem check5118 : test 5118 Bundle0639.v6 (EdenMoment.prices 5118) pk5118.result = true := by decide +kernel
theorem ok5118 : Done EdenMoment.prices 5118 := ⟨Bundle0639.v6,pk5118,check5118⟩

private noncomputable def pk5119 : Packet EdenMoment.prices 5119 Bundle0639.v7 :=
  witness% EdenMoment.prices 5119 Zone639.valid7 Bundle0639.v7
private theorem check5119 : test 5119 Bundle0639.v7 (EdenMoment.prices 5119) pk5119.result = true := by decide +kernel
theorem ok5119 : Done EdenMoment.prices 5119 := ⟨Bundle0639.v7,pk5119,check5119⟩
theorem ready : Complete prices 5116 5120 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5116) (EdenMoment.single ok5117)) (EdenMoment.merge (EdenMoment.single ok5118) (EdenMoment.single ok5119)))
end TiltSeg1279
#print axioms TiltSeg1279.ready
