import TiltDB
import TiltImport
import Zone0520
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1040

private noncomputable def pk4160 : Packet EdenMoment.prices 4160 Bundle0520.v0 :=
  witness% EdenMoment.prices 4160 Zone520.valid0 Bundle0520.v0
private theorem check4160 : test 4160 Bundle0520.v0 (EdenMoment.prices 4160) pk4160.result = true := by decide +kernel
theorem ok4160 : Done EdenMoment.prices 4160 := ⟨Bundle0520.v0,pk4160,check4160⟩

private noncomputable def pk4161 : Packet EdenMoment.prices 4161 Bundle0520.v1 :=
  witness% EdenMoment.prices 4161 Zone520.valid1 Bundle0520.v1
private theorem check4161 : test 4161 Bundle0520.v1 (EdenMoment.prices 4161) pk4161.result = true := by decide +kernel
theorem ok4161 : Done EdenMoment.prices 4161 := ⟨Bundle0520.v1,pk4161,check4161⟩

private noncomputable def pk4162 : Packet EdenMoment.prices 4162 Bundle0520.v2 :=
  witness% EdenMoment.prices 4162 Zone520.valid2 Bundle0520.v2
private theorem check4162 : test 4162 Bundle0520.v2 (EdenMoment.prices 4162) pk4162.result = true := by decide +kernel
theorem ok4162 : Done EdenMoment.prices 4162 := ⟨Bundle0520.v2,pk4162,check4162⟩

private noncomputable def pk4163 : Packet EdenMoment.prices 4163 Bundle0520.v3 :=
  witness% EdenMoment.prices 4163 Zone520.valid3 Bundle0520.v3
private theorem check4163 : test 4163 Bundle0520.v3 (EdenMoment.prices 4163) pk4163.result = true := by decide +kernel
theorem ok4163 : Done EdenMoment.prices 4163 := ⟨Bundle0520.v3,pk4163,check4163⟩
theorem ready : Complete prices 4160 4164 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4160) (EdenMoment.single ok4161)) (EdenMoment.merge (EdenMoment.single ok4162) (EdenMoment.single ok4163)))
end TiltSeg1040
#print axioms TiltSeg1040.ready
