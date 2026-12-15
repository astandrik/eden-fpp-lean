import TiltDB
import TiltImport
import Zone0656
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1313

private noncomputable def pk5252 : Packet EdenMoment.prices 5252 Bundle0656.v4 :=
  witness% EdenMoment.prices 5252 Zone656.valid4 Bundle0656.v4
private theorem check5252 : test 5252 Bundle0656.v4 (EdenMoment.prices 5252) pk5252.result = true := by decide +kernel
theorem ok5252 : Done EdenMoment.prices 5252 := ⟨Bundle0656.v4,pk5252,check5252⟩

private noncomputable def pk5253 : Packet EdenMoment.prices 5253 Bundle0656.v5 :=
  witness% EdenMoment.prices 5253 Zone656.valid5 Bundle0656.v5
private theorem check5253 : test 5253 Bundle0656.v5 (EdenMoment.prices 5253) pk5253.result = true := by decide +kernel
theorem ok5253 : Done EdenMoment.prices 5253 := ⟨Bundle0656.v5,pk5253,check5253⟩

private noncomputable def pk5254 : Packet EdenMoment.prices 5254 Bundle0656.v6 :=
  witness% EdenMoment.prices 5254 Zone656.valid6 Bundle0656.v6
private theorem check5254 : test 5254 Bundle0656.v6 (EdenMoment.prices 5254) pk5254.result = true := by decide +kernel
theorem ok5254 : Done EdenMoment.prices 5254 := ⟨Bundle0656.v6,pk5254,check5254⟩

private noncomputable def pk5255 : Packet EdenMoment.prices 5255 Bundle0656.v7 :=
  witness% EdenMoment.prices 5255 Zone656.valid7 Bundle0656.v7
private theorem check5255 : test 5255 Bundle0656.v7 (EdenMoment.prices 5255) pk5255.result = true := by decide +kernel
theorem ok5255 : Done EdenMoment.prices 5255 := ⟨Bundle0656.v7,pk5255,check5255⟩
theorem ready : Complete prices 5252 5256 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5252) (EdenMoment.single ok5253)) (EdenMoment.merge (EdenMoment.single ok5254) (EdenMoment.single ok5255)))
end TiltSeg1313
#print axioms TiltSeg1313.ready
