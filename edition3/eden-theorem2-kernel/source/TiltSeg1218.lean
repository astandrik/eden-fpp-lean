import TiltDB
import TiltImport
import Zone0609
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1218

private noncomputable def pk4872 : Packet EdenMoment.prices 4872 Bundle0609.v0 :=
  witness% EdenMoment.prices 4872 Zone609.valid0 Bundle0609.v0
private theorem check4872 : test 4872 Bundle0609.v0 (EdenMoment.prices 4872) pk4872.result = true := by decide +kernel
theorem ok4872 : Done EdenMoment.prices 4872 := ⟨Bundle0609.v0,pk4872,check4872⟩

private noncomputable def pk4873 : Packet EdenMoment.prices 4873 Bundle0609.v1 :=
  witness% EdenMoment.prices 4873 Zone609.valid1 Bundle0609.v1
private theorem check4873 : test 4873 Bundle0609.v1 (EdenMoment.prices 4873) pk4873.result = true := by decide +kernel
theorem ok4873 : Done EdenMoment.prices 4873 := ⟨Bundle0609.v1,pk4873,check4873⟩

private noncomputable def pk4874 : Packet EdenMoment.prices 4874 Bundle0609.v2 :=
  witness% EdenMoment.prices 4874 Zone609.valid2 Bundle0609.v2
private theorem check4874 : test 4874 Bundle0609.v2 (EdenMoment.prices 4874) pk4874.result = true := by decide +kernel
theorem ok4874 : Done EdenMoment.prices 4874 := ⟨Bundle0609.v2,pk4874,check4874⟩

private noncomputable def pk4875 : Packet EdenMoment.prices 4875 Bundle0609.v3 :=
  witness% EdenMoment.prices 4875 Zone609.valid3 Bundle0609.v3
private theorem check4875 : test 4875 Bundle0609.v3 (EdenMoment.prices 4875) pk4875.result = true := by decide +kernel
theorem ok4875 : Done EdenMoment.prices 4875 := ⟨Bundle0609.v3,pk4875,check4875⟩
theorem ready : Complete prices 4872 4876 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4872) (EdenMoment.single ok4873)) (EdenMoment.merge (EdenMoment.single ok4874) (EdenMoment.single ok4875)))
end TiltSeg1218
#print axioms TiltSeg1218.ready
