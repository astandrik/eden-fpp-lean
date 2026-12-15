import TiltDB
import TiltImport
import Zone0097
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0194

private noncomputable def pk776 : Packet EdenMoment.prices 776 Bundle0097.v0 :=
  witness% EdenMoment.prices 776 Zone97.valid0 Bundle0097.v0
private theorem check776 : test 776 Bundle0097.v0 (EdenMoment.prices 776) pk776.result = true := by decide +kernel
theorem ok776 : Done EdenMoment.prices 776 := ⟨Bundle0097.v0,pk776,check776⟩

private noncomputable def pk777 : Packet EdenMoment.prices 777 Bundle0097.v1 :=
  witness% EdenMoment.prices 777 Zone97.valid1 Bundle0097.v1
private theorem check777 : test 777 Bundle0097.v1 (EdenMoment.prices 777) pk777.result = true := by decide +kernel
theorem ok777 : Done EdenMoment.prices 777 := ⟨Bundle0097.v1,pk777,check777⟩

private noncomputable def pk778 : Packet EdenMoment.prices 778 Bundle0097.v2 :=
  witness% EdenMoment.prices 778 Zone97.valid2 Bundle0097.v2
private theorem check778 : test 778 Bundle0097.v2 (EdenMoment.prices 778) pk778.result = true := by decide +kernel
theorem ok778 : Done EdenMoment.prices 778 := ⟨Bundle0097.v2,pk778,check778⟩

private noncomputable def pk779 : Packet EdenMoment.prices 779 Bundle0097.v3 :=
  witness% EdenMoment.prices 779 Zone97.valid3 Bundle0097.v3
private theorem check779 : test 779 Bundle0097.v3 (EdenMoment.prices 779) pk779.result = true := by decide +kernel
theorem ok779 : Done EdenMoment.prices 779 := ⟨Bundle0097.v3,pk779,check779⟩
theorem ready : Complete prices 776 780 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok776) (EdenMoment.single ok777)) (EdenMoment.merge (EdenMoment.single ok778) (EdenMoment.single ok779)))
end TiltSeg0194
#print axioms TiltSeg0194.ready
