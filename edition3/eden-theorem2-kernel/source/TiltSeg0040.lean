import TiltDB
import TiltImport
import Zone0020
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0040

private noncomputable def pk160 : Packet EdenMoment.prices 160 Bundle0020.v0 :=
  witness% EdenMoment.prices 160 Zone20.valid0 Bundle0020.v0
private theorem check160 : test 160 Bundle0020.v0 (EdenMoment.prices 160) pk160.result = true := by decide +kernel
theorem ok160 : Done EdenMoment.prices 160 := ⟨Bundle0020.v0,pk160,check160⟩

private noncomputable def pk161 : Packet EdenMoment.prices 161 Bundle0020.v1 :=
  witness% EdenMoment.prices 161 Zone20.valid1 Bundle0020.v1
private theorem check161 : test 161 Bundle0020.v1 (EdenMoment.prices 161) pk161.result = true := by decide +kernel
theorem ok161 : Done EdenMoment.prices 161 := ⟨Bundle0020.v1,pk161,check161⟩

private noncomputable def pk162 : Packet EdenMoment.prices 162 Bundle0020.v2 :=
  witness% EdenMoment.prices 162 Zone20.valid2 Bundle0020.v2
private theorem check162 : test 162 Bundle0020.v2 (EdenMoment.prices 162) pk162.result = true := by decide +kernel
theorem ok162 : Done EdenMoment.prices 162 := ⟨Bundle0020.v2,pk162,check162⟩

private noncomputable def pk163 : Packet EdenMoment.prices 163 Bundle0020.v3 :=
  witness% EdenMoment.prices 163 Zone20.valid3 Bundle0020.v3
private theorem check163 : test 163 Bundle0020.v3 (EdenMoment.prices 163) pk163.result = true := by decide +kernel
theorem ok163 : Done EdenMoment.prices 163 := ⟨Bundle0020.v3,pk163,check163⟩
theorem ready : Complete prices 160 164 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok160) (EdenMoment.single ok161)) (EdenMoment.merge (EdenMoment.single ok162) (EdenMoment.single ok163)))
end TiltSeg0040
#print axioms TiltSeg0040.ready
