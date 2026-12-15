import TiltDB
import TiltImport
import Zone0093
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0186

private noncomputable def pk744 : Packet EdenMoment.prices 744 Bundle0093.v0 :=
  witness% EdenMoment.prices 744 Zone93.valid0 Bundle0093.v0
private theorem check744 : test 744 Bundle0093.v0 (EdenMoment.prices 744) pk744.result = true := by decide +kernel
theorem ok744 : Done EdenMoment.prices 744 := ⟨Bundle0093.v0,pk744,check744⟩

private noncomputable def pk745 : Packet EdenMoment.prices 745 Bundle0093.v1 :=
  witness% EdenMoment.prices 745 Zone93.valid1 Bundle0093.v1
private theorem check745 : test 745 Bundle0093.v1 (EdenMoment.prices 745) pk745.result = true := by decide +kernel
theorem ok745 : Done EdenMoment.prices 745 := ⟨Bundle0093.v1,pk745,check745⟩

private noncomputable def pk746 : Packet EdenMoment.prices 746 Bundle0093.v2 :=
  witness% EdenMoment.prices 746 Zone93.valid2 Bundle0093.v2
private theorem check746 : test 746 Bundle0093.v2 (EdenMoment.prices 746) pk746.result = true := by decide +kernel
theorem ok746 : Done EdenMoment.prices 746 := ⟨Bundle0093.v2,pk746,check746⟩

private noncomputable def pk747 : Packet EdenMoment.prices 747 Bundle0093.v3 :=
  witness% EdenMoment.prices 747 Zone93.valid3 Bundle0093.v3
private theorem check747 : test 747 Bundle0093.v3 (EdenMoment.prices 747) pk747.result = true := by decide +kernel
theorem ok747 : Done EdenMoment.prices 747 := ⟨Bundle0093.v3,pk747,check747⟩
theorem ready : Complete prices 744 748 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok744) (EdenMoment.single ok745)) (EdenMoment.merge (EdenMoment.single ok746) (EdenMoment.single ok747)))
end TiltSeg0186
#print axioms TiltSeg0186.ready
