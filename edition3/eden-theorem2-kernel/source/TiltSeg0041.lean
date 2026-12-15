import TiltDB
import TiltImport
import Zone0020
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0041

private noncomputable def pk164 : Packet EdenMoment.prices 164 Bundle0020.v4 :=
  witness% EdenMoment.prices 164 Zone20.valid4 Bundle0020.v4
private theorem check164 : test 164 Bundle0020.v4 (EdenMoment.prices 164) pk164.result = true := by decide +kernel
theorem ok164 : Done EdenMoment.prices 164 := ⟨Bundle0020.v4,pk164,check164⟩

private noncomputable def pk165 : Packet EdenMoment.prices 165 Bundle0020.v5 :=
  witness% EdenMoment.prices 165 Zone20.valid5 Bundle0020.v5
private theorem check165 : test 165 Bundle0020.v5 (EdenMoment.prices 165) pk165.result = true := by decide +kernel
theorem ok165 : Done EdenMoment.prices 165 := ⟨Bundle0020.v5,pk165,check165⟩

private noncomputable def pk166 : Packet EdenMoment.prices 166 Bundle0020.v6 :=
  witness% EdenMoment.prices 166 Zone20.valid6 Bundle0020.v6
private theorem check166 : test 166 Bundle0020.v6 (EdenMoment.prices 166) pk166.result = true := by decide +kernel
theorem ok166 : Done EdenMoment.prices 166 := ⟨Bundle0020.v6,pk166,check166⟩

private noncomputable def pk167 : Packet EdenMoment.prices 167 Bundle0020.v7 :=
  witness% EdenMoment.prices 167 Zone20.valid7 Bundle0020.v7
private theorem check167 : test 167 Bundle0020.v7 (EdenMoment.prices 167) pk167.result = true := by decide +kernel
theorem ok167 : Done EdenMoment.prices 167 := ⟨Bundle0020.v7,pk167,check167⟩
theorem ready : Complete prices 164 168 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok164) (EdenMoment.single ok165)) (EdenMoment.merge (EdenMoment.single ok166) (EdenMoment.single ok167)))
end TiltSeg0041
#print axioms TiltSeg0041.ready
