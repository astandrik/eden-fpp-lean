import TiltDB
import TiltImport
import Zone0014
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0029

private noncomputable def pk116 : Packet EdenMoment.prices 116 Bundle0014.v4 :=
  witness% EdenMoment.prices 116 Zone14.valid4 Bundle0014.v4
private theorem check116 : test 116 Bundle0014.v4 (EdenMoment.prices 116) pk116.result = true := by decide +kernel
theorem ok116 : Done EdenMoment.prices 116 := ⟨Bundle0014.v4,pk116,check116⟩

private noncomputable def pk117 : Packet EdenMoment.prices 117 Bundle0014.v5 :=
  witness% EdenMoment.prices 117 Zone14.valid5 Bundle0014.v5
private theorem check117 : test 117 Bundle0014.v5 (EdenMoment.prices 117) pk117.result = true := by decide +kernel
theorem ok117 : Done EdenMoment.prices 117 := ⟨Bundle0014.v5,pk117,check117⟩

private noncomputable def pk118 : Packet EdenMoment.prices 118 Bundle0014.v6 :=
  witness% EdenMoment.prices 118 Zone14.valid6 Bundle0014.v6
private theorem check118 : test 118 Bundle0014.v6 (EdenMoment.prices 118) pk118.result = true := by decide +kernel
theorem ok118 : Done EdenMoment.prices 118 := ⟨Bundle0014.v6,pk118,check118⟩

private noncomputable def pk119 : Packet EdenMoment.prices 119 Bundle0014.v7 :=
  witness% EdenMoment.prices 119 Zone14.valid7 Bundle0014.v7
private theorem check119 : test 119 Bundle0014.v7 (EdenMoment.prices 119) pk119.result = true := by decide +kernel
theorem ok119 : Done EdenMoment.prices 119 := ⟨Bundle0014.v7,pk119,check119⟩
theorem ready : Complete prices 116 120 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok116) (EdenMoment.single ok117)) (EdenMoment.merge (EdenMoment.single ok118) (EdenMoment.single ok119)))
end TiltSeg0029
#print axioms TiltSeg0029.ready
