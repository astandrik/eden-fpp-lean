import TiltDB
import TiltImport
import Zone0081
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0162

private noncomputable def pk648 : Packet EdenMoment.prices 648 Bundle0081.v0 :=
  witness% EdenMoment.prices 648 Zone81.valid0 Bundle0081.v0
private theorem check648 : test 648 Bundle0081.v0 (EdenMoment.prices 648) pk648.result = true := by decide +kernel
theorem ok648 : Done EdenMoment.prices 648 := ⟨Bundle0081.v0,pk648,check648⟩

private noncomputable def pk649 : Packet EdenMoment.prices 649 Bundle0081.v1 :=
  witness% EdenMoment.prices 649 Zone81.valid1 Bundle0081.v1
private theorem check649 : test 649 Bundle0081.v1 (EdenMoment.prices 649) pk649.result = true := by decide +kernel
theorem ok649 : Done EdenMoment.prices 649 := ⟨Bundle0081.v1,pk649,check649⟩

private noncomputable def pk650 : Packet EdenMoment.prices 650 Bundle0081.v2 :=
  witness% EdenMoment.prices 650 Zone81.valid2 Bundle0081.v2
private theorem check650 : test 650 Bundle0081.v2 (EdenMoment.prices 650) pk650.result = true := by decide +kernel
theorem ok650 : Done EdenMoment.prices 650 := ⟨Bundle0081.v2,pk650,check650⟩

private noncomputable def pk651 : Packet EdenMoment.prices 651 Bundle0081.v3 :=
  witness% EdenMoment.prices 651 Zone81.valid3 Bundle0081.v3
private theorem check651 : test 651 Bundle0081.v3 (EdenMoment.prices 651) pk651.result = true := by decide +kernel
theorem ok651 : Done EdenMoment.prices 651 := ⟨Bundle0081.v3,pk651,check651⟩
theorem ready : Complete prices 648 652 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok648) (EdenMoment.single ok649)) (EdenMoment.merge (EdenMoment.single ok650) (EdenMoment.single ok651)))
end TiltSeg0162
#print axioms TiltSeg0162.ready
