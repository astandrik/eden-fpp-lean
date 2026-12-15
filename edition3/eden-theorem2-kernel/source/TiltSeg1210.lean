import TiltDB
import TiltImport
import Zone0605
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1210

private noncomputable def pk4840 : Packet EdenMoment.prices 4840 Bundle0605.v0 :=
  witness% EdenMoment.prices 4840 Zone605.valid0 Bundle0605.v0
private theorem check4840 : test 4840 Bundle0605.v0 (EdenMoment.prices 4840) pk4840.result = true := by decide +kernel
theorem ok4840 : Done EdenMoment.prices 4840 := ⟨Bundle0605.v0,pk4840,check4840⟩

private noncomputable def pk4841 : Packet EdenMoment.prices 4841 Bundle0605.v1 :=
  witness% EdenMoment.prices 4841 Zone605.valid1 Bundle0605.v1
private theorem check4841 : test 4841 Bundle0605.v1 (EdenMoment.prices 4841) pk4841.result = true := by decide +kernel
theorem ok4841 : Done EdenMoment.prices 4841 := ⟨Bundle0605.v1,pk4841,check4841⟩

private noncomputable def pk4842 : Packet EdenMoment.prices 4842 Bundle0605.v2 :=
  witness% EdenMoment.prices 4842 Zone605.valid2 Bundle0605.v2
private theorem check4842 : test 4842 Bundle0605.v2 (EdenMoment.prices 4842) pk4842.result = true := by decide +kernel
theorem ok4842 : Done EdenMoment.prices 4842 := ⟨Bundle0605.v2,pk4842,check4842⟩

private noncomputable def pk4843 : Packet EdenMoment.prices 4843 Bundle0605.v3 :=
  witness% EdenMoment.prices 4843 Zone605.valid3 Bundle0605.v3
private theorem check4843 : test 4843 Bundle0605.v3 (EdenMoment.prices 4843) pk4843.result = true := by decide +kernel
theorem ok4843 : Done EdenMoment.prices 4843 := ⟨Bundle0605.v3,pk4843,check4843⟩
theorem ready : Complete prices 4840 4844 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4840) (EdenMoment.single ok4841)) (EdenMoment.merge (EdenMoment.single ok4842) (EdenMoment.single ok4843)))
end TiltSeg1210
#print axioms TiltSeg1210.ready
