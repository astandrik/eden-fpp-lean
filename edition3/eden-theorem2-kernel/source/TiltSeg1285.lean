import TiltDB
import TiltImport
import Zone0642
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1285

private noncomputable def pk5140 : Packet EdenMoment.prices 5140 Bundle0642.v4 :=
  witness% EdenMoment.prices 5140 Zone642.valid4 Bundle0642.v4
private theorem check5140 : test 5140 Bundle0642.v4 (EdenMoment.prices 5140) pk5140.result = true := by decide +kernel
theorem ok5140 : Done EdenMoment.prices 5140 := ⟨Bundle0642.v4,pk5140,check5140⟩

private noncomputable def pk5141 : Packet EdenMoment.prices 5141 Bundle0642.v5 :=
  witness% EdenMoment.prices 5141 Zone642.valid5 Bundle0642.v5
private theorem check5141 : test 5141 Bundle0642.v5 (EdenMoment.prices 5141) pk5141.result = true := by decide +kernel
theorem ok5141 : Done EdenMoment.prices 5141 := ⟨Bundle0642.v5,pk5141,check5141⟩

private noncomputable def pk5142 : Packet EdenMoment.prices 5142 Bundle0642.v6 :=
  witness% EdenMoment.prices 5142 Zone642.valid6 Bundle0642.v6
private theorem check5142 : test 5142 Bundle0642.v6 (EdenMoment.prices 5142) pk5142.result = true := by decide +kernel
theorem ok5142 : Done EdenMoment.prices 5142 := ⟨Bundle0642.v6,pk5142,check5142⟩

private noncomputable def pk5143 : Packet EdenMoment.prices 5143 Bundle0642.v7 :=
  witness% EdenMoment.prices 5143 Zone642.valid7 Bundle0642.v7
private theorem check5143 : test 5143 Bundle0642.v7 (EdenMoment.prices 5143) pk5143.result = true := by decide +kernel
theorem ok5143 : Done EdenMoment.prices 5143 := ⟨Bundle0642.v7,pk5143,check5143⟩
theorem ready : Complete prices 5140 5144 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5140) (EdenMoment.single ok5141)) (EdenMoment.merge (EdenMoment.single ok5142) (EdenMoment.single ok5143)))
end TiltSeg1285
#print axioms TiltSeg1285.ready
