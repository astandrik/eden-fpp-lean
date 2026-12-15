import TiltDB
import TiltImport
import Zone0514
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1029

private noncomputable def pk4116 : Packet EdenMoment.prices 4116 Bundle0514.v4 :=
  witness% EdenMoment.prices 4116 Zone514.valid4 Bundle0514.v4
private theorem check4116 : test 4116 Bundle0514.v4 (EdenMoment.prices 4116) pk4116.result = true := by decide +kernel
theorem ok4116 : Done EdenMoment.prices 4116 := ⟨Bundle0514.v4,pk4116,check4116⟩

private noncomputable def pk4117 : Packet EdenMoment.prices 4117 Bundle0514.v5 :=
  witness% EdenMoment.prices 4117 Zone514.valid5 Bundle0514.v5
private theorem check4117 : test 4117 Bundle0514.v5 (EdenMoment.prices 4117) pk4117.result = true := by decide +kernel
theorem ok4117 : Done EdenMoment.prices 4117 := ⟨Bundle0514.v5,pk4117,check4117⟩

private noncomputable def pk4118 : Packet EdenMoment.prices 4118 Bundle0514.v6 :=
  witness% EdenMoment.prices 4118 Zone514.valid6 Bundle0514.v6
private theorem check4118 : test 4118 Bundle0514.v6 (EdenMoment.prices 4118) pk4118.result = true := by decide +kernel
theorem ok4118 : Done EdenMoment.prices 4118 := ⟨Bundle0514.v6,pk4118,check4118⟩

private noncomputable def pk4119 : Packet EdenMoment.prices 4119 Bundle0514.v7 :=
  witness% EdenMoment.prices 4119 Zone514.valid7 Bundle0514.v7
private theorem check4119 : test 4119 Bundle0514.v7 (EdenMoment.prices 4119) pk4119.result = true := by decide +kernel
theorem ok4119 : Done EdenMoment.prices 4119 := ⟨Bundle0514.v7,pk4119,check4119⟩
theorem ready : Complete prices 4116 4120 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4116) (EdenMoment.single ok4117)) (EdenMoment.merge (EdenMoment.single ok4118) (EdenMoment.single ok4119)))
end TiltSeg1029
#print axioms TiltSeg1029.ready
