import TiltDB
import TiltImport
import Zone0642
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1284

private noncomputable def pk5136 : Packet EdenMoment.prices 5136 Bundle0642.v0 :=
  witness% EdenMoment.prices 5136 Zone642.valid0 Bundle0642.v0
private theorem check5136 : test 5136 Bundle0642.v0 (EdenMoment.prices 5136) pk5136.result = true := by decide +kernel
theorem ok5136 : Done EdenMoment.prices 5136 := ⟨Bundle0642.v0,pk5136,check5136⟩

private noncomputable def pk5137 : Packet EdenMoment.prices 5137 Bundle0642.v1 :=
  witness% EdenMoment.prices 5137 Zone642.valid1 Bundle0642.v1
private theorem check5137 : test 5137 Bundle0642.v1 (EdenMoment.prices 5137) pk5137.result = true := by decide +kernel
theorem ok5137 : Done EdenMoment.prices 5137 := ⟨Bundle0642.v1,pk5137,check5137⟩

private noncomputable def pk5138 : Packet EdenMoment.prices 5138 Bundle0642.v2 :=
  witness% EdenMoment.prices 5138 Zone642.valid2 Bundle0642.v2
private theorem check5138 : test 5138 Bundle0642.v2 (EdenMoment.prices 5138) pk5138.result = true := by decide +kernel
theorem ok5138 : Done EdenMoment.prices 5138 := ⟨Bundle0642.v2,pk5138,check5138⟩

private noncomputable def pk5139 : Packet EdenMoment.prices 5139 Bundle0642.v3 :=
  witness% EdenMoment.prices 5139 Zone642.valid3 Bundle0642.v3
private theorem check5139 : test 5139 Bundle0642.v3 (EdenMoment.prices 5139) pk5139.result = true := by decide +kernel
theorem ok5139 : Done EdenMoment.prices 5139 := ⟨Bundle0642.v3,pk5139,check5139⟩
theorem ready : Complete prices 5136 5140 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5136) (EdenMoment.single ok5137)) (EdenMoment.merge (EdenMoment.single ok5138) (EdenMoment.single ok5139)))
end TiltSeg1284
#print axioms TiltSeg1284.ready
