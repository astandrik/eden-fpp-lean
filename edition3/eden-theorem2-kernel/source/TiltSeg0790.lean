import TiltDB
import TiltImport
import Zone0395
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0790

private noncomputable def pk3160 : Packet EdenMoment.prices 3160 Bundle0395.v0 :=
  witness% EdenMoment.prices 3160 Zone395.valid0 Bundle0395.v0
private theorem check3160 : test 3160 Bundle0395.v0 (EdenMoment.prices 3160) pk3160.result = true := by decide +kernel
theorem ok3160 : Done EdenMoment.prices 3160 := ⟨Bundle0395.v0,pk3160,check3160⟩

private noncomputable def pk3161 : Packet EdenMoment.prices 3161 Bundle0395.v1 :=
  witness% EdenMoment.prices 3161 Zone395.valid1 Bundle0395.v1
private theorem check3161 : test 3161 Bundle0395.v1 (EdenMoment.prices 3161) pk3161.result = true := by decide +kernel
theorem ok3161 : Done EdenMoment.prices 3161 := ⟨Bundle0395.v1,pk3161,check3161⟩

private noncomputable def pk3162 : Packet EdenMoment.prices 3162 Bundle0395.v2 :=
  witness% EdenMoment.prices 3162 Zone395.valid2 Bundle0395.v2
private theorem check3162 : test 3162 Bundle0395.v2 (EdenMoment.prices 3162) pk3162.result = true := by decide +kernel
theorem ok3162 : Done EdenMoment.prices 3162 := ⟨Bundle0395.v2,pk3162,check3162⟩

private noncomputable def pk3163 : Packet EdenMoment.prices 3163 Bundle0395.v3 :=
  witness% EdenMoment.prices 3163 Zone395.valid3 Bundle0395.v3
private theorem check3163 : test 3163 Bundle0395.v3 (EdenMoment.prices 3163) pk3163.result = true := by decide +kernel
theorem ok3163 : Done EdenMoment.prices 3163 := ⟨Bundle0395.v3,pk3163,check3163⟩
theorem ready : Complete prices 3160 3164 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3160) (EdenMoment.single ok3161)) (EdenMoment.merge (EdenMoment.single ok3162) (EdenMoment.single ok3163)))
end TiltSeg0790
#print axioms TiltSeg0790.ready
