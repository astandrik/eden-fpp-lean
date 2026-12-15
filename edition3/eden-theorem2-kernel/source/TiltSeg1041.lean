import TiltDB
import TiltImport
import Zone0520
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1041

private noncomputable def pk4164 : Packet EdenMoment.prices 4164 Bundle0520.v4 :=
  witness% EdenMoment.prices 4164 Zone520.valid4 Bundle0520.v4
private theorem check4164 : test 4164 Bundle0520.v4 (EdenMoment.prices 4164) pk4164.result = true := by decide +kernel
theorem ok4164 : Done EdenMoment.prices 4164 := ⟨Bundle0520.v4,pk4164,check4164⟩

private noncomputable def pk4165 : Packet EdenMoment.prices 4165 Bundle0520.v5 :=
  witness% EdenMoment.prices 4165 Zone520.valid5 Bundle0520.v5
private theorem check4165 : test 4165 Bundle0520.v5 (EdenMoment.prices 4165) pk4165.result = true := by decide +kernel
theorem ok4165 : Done EdenMoment.prices 4165 := ⟨Bundle0520.v5,pk4165,check4165⟩

private noncomputable def pk4166 : Packet EdenMoment.prices 4166 Bundle0520.v6 :=
  witness% EdenMoment.prices 4166 Zone520.valid6 Bundle0520.v6
private theorem check4166 : test 4166 Bundle0520.v6 (EdenMoment.prices 4166) pk4166.result = true := by decide +kernel
theorem ok4166 : Done EdenMoment.prices 4166 := ⟨Bundle0520.v6,pk4166,check4166⟩

private noncomputable def pk4167 : Packet EdenMoment.prices 4167 Bundle0520.v7 :=
  witness% EdenMoment.prices 4167 Zone520.valid7 Bundle0520.v7
private theorem check4167 : test 4167 Bundle0520.v7 (EdenMoment.prices 4167) pk4167.result = true := by decide +kernel
theorem ok4167 : Done EdenMoment.prices 4167 := ⟨Bundle0520.v7,pk4167,check4167⟩
theorem ready : Complete prices 4164 4168 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4164) (EdenMoment.single ok4165)) (EdenMoment.merge (EdenMoment.single ok4166) (EdenMoment.single ok4167)))
end TiltSeg1041
#print axioms TiltSeg1041.ready
