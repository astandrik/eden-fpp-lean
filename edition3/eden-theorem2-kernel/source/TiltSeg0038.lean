import TiltDB
import TiltImport
import Zone0019
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0038

private noncomputable def pk152 : Packet EdenMoment.prices 152 Bundle0019.v0 :=
  witness% EdenMoment.prices 152 Zone19.valid0 Bundle0019.v0
private theorem check152 : test 152 Bundle0019.v0 (EdenMoment.prices 152) pk152.result = true := by decide +kernel
theorem ok152 : Done EdenMoment.prices 152 := ⟨Bundle0019.v0,pk152,check152⟩

private noncomputable def pk153 : Packet EdenMoment.prices 153 Bundle0019.v1 :=
  witness% EdenMoment.prices 153 Zone19.valid1 Bundle0019.v1
private theorem check153 : test 153 Bundle0019.v1 (EdenMoment.prices 153) pk153.result = true := by decide +kernel
theorem ok153 : Done EdenMoment.prices 153 := ⟨Bundle0019.v1,pk153,check153⟩

private noncomputable def pk154 : Packet EdenMoment.prices 154 Bundle0019.v2 :=
  witness% EdenMoment.prices 154 Zone19.valid2 Bundle0019.v2
private theorem check154 : test 154 Bundle0019.v2 (EdenMoment.prices 154) pk154.result = true := by decide +kernel
theorem ok154 : Done EdenMoment.prices 154 := ⟨Bundle0019.v2,pk154,check154⟩

private noncomputable def pk155 : Packet EdenMoment.prices 155 Bundle0019.v3 :=
  witness% EdenMoment.prices 155 Zone19.valid3 Bundle0019.v3
private theorem check155 : test 155 Bundle0019.v3 (EdenMoment.prices 155) pk155.result = true := by decide +kernel
theorem ok155 : Done EdenMoment.prices 155 := ⟨Bundle0019.v3,pk155,check155⟩
theorem ready : Complete prices 152 156 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok152) (EdenMoment.single ok153)) (EdenMoment.merge (EdenMoment.single ok154) (EdenMoment.single ok155)))
end TiltSeg0038
#print axioms TiltSeg0038.ready
