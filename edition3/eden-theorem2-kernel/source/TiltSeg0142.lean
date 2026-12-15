import TiltDB
import TiltImport
import Zone0071
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0142

private noncomputable def pk568 : Packet EdenMoment.prices 568 Bundle0071.v0 :=
  witness% EdenMoment.prices 568 Zone71.valid0 Bundle0071.v0
private theorem check568 : test 568 Bundle0071.v0 (EdenMoment.prices 568) pk568.result = true := by decide +kernel
theorem ok568 : Done EdenMoment.prices 568 := ⟨Bundle0071.v0,pk568,check568⟩

private noncomputable def pk569 : Packet EdenMoment.prices 569 Bundle0071.v1 :=
  witness% EdenMoment.prices 569 Zone71.valid1 Bundle0071.v1
private theorem check569 : test 569 Bundle0071.v1 (EdenMoment.prices 569) pk569.result = true := by decide +kernel
theorem ok569 : Done EdenMoment.prices 569 := ⟨Bundle0071.v1,pk569,check569⟩

private noncomputable def pk570 : Packet EdenMoment.prices 570 Bundle0071.v2 :=
  witness% EdenMoment.prices 570 Zone71.valid2 Bundle0071.v2
private theorem check570 : test 570 Bundle0071.v2 (EdenMoment.prices 570) pk570.result = true := by decide +kernel
theorem ok570 : Done EdenMoment.prices 570 := ⟨Bundle0071.v2,pk570,check570⟩

private noncomputable def pk571 : Packet EdenMoment.prices 571 Bundle0071.v3 :=
  witness% EdenMoment.prices 571 Zone71.valid3 Bundle0071.v3
private theorem check571 : test 571 Bundle0071.v3 (EdenMoment.prices 571) pk571.result = true := by decide +kernel
theorem ok571 : Done EdenMoment.prices 571 := ⟨Bundle0071.v3,pk571,check571⟩
theorem ready : Complete prices 568 572 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok568) (EdenMoment.single ok569)) (EdenMoment.merge (EdenMoment.single ok570) (EdenMoment.single ok571)))
end TiltSeg0142
#print axioms TiltSeg0142.ready
