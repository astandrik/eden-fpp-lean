import TiltDB
import TiltImport
import Zone0596
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1192

private noncomputable def pk4768 : Packet EdenMoment.prices 4768 Bundle0596.v0 :=
  witness% EdenMoment.prices 4768 Zone596.valid0 Bundle0596.v0
private theorem check4768 : test 4768 Bundle0596.v0 (EdenMoment.prices 4768) pk4768.result = true := by decide +kernel
theorem ok4768 : Done EdenMoment.prices 4768 := ⟨Bundle0596.v0,pk4768,check4768⟩

private noncomputable def pk4769 : Packet EdenMoment.prices 4769 Bundle0596.v1 :=
  witness% EdenMoment.prices 4769 Zone596.valid1 Bundle0596.v1
private theorem check4769 : test 4769 Bundle0596.v1 (EdenMoment.prices 4769) pk4769.result = true := by decide +kernel
theorem ok4769 : Done EdenMoment.prices 4769 := ⟨Bundle0596.v1,pk4769,check4769⟩

private noncomputable def pk4770 : Packet EdenMoment.prices 4770 Bundle0596.v2 :=
  witness% EdenMoment.prices 4770 Zone596.valid2 Bundle0596.v2
private theorem check4770 : test 4770 Bundle0596.v2 (EdenMoment.prices 4770) pk4770.result = true := by decide +kernel
theorem ok4770 : Done EdenMoment.prices 4770 := ⟨Bundle0596.v2,pk4770,check4770⟩

private noncomputable def pk4771 : Packet EdenMoment.prices 4771 Bundle0596.v3 :=
  witness% EdenMoment.prices 4771 Zone596.valid3 Bundle0596.v3
private theorem check4771 : test 4771 Bundle0596.v3 (EdenMoment.prices 4771) pk4771.result = true := by decide +kernel
theorem ok4771 : Done EdenMoment.prices 4771 := ⟨Bundle0596.v3,pk4771,check4771⟩
theorem ready : Complete prices 4768 4772 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4768) (EdenMoment.single ok4769)) (EdenMoment.merge (EdenMoment.single ok4770) (EdenMoment.single ok4771)))
end TiltSeg1192
#print axioms TiltSeg1192.ready
