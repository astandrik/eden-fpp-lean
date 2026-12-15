import TiltDB
import TiltImport
import Zone0461
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0922

private noncomputable def pk3688 : Packet EdenMoment.prices 3688 Bundle0461.v0 :=
  witness% EdenMoment.prices 3688 Zone461.valid0 Bundle0461.v0
private theorem check3688 : test 3688 Bundle0461.v0 (EdenMoment.prices 3688) pk3688.result = true := by decide +kernel
theorem ok3688 : Done EdenMoment.prices 3688 := ⟨Bundle0461.v0,pk3688,check3688⟩

private noncomputable def pk3689 : Packet EdenMoment.prices 3689 Bundle0461.v1 :=
  witness% EdenMoment.prices 3689 Zone461.valid1 Bundle0461.v1
private theorem check3689 : test 3689 Bundle0461.v1 (EdenMoment.prices 3689) pk3689.result = true := by decide +kernel
theorem ok3689 : Done EdenMoment.prices 3689 := ⟨Bundle0461.v1,pk3689,check3689⟩

private noncomputable def pk3690 : Packet EdenMoment.prices 3690 Bundle0461.v2 :=
  witness% EdenMoment.prices 3690 Zone461.valid2 Bundle0461.v2
private theorem check3690 : test 3690 Bundle0461.v2 (EdenMoment.prices 3690) pk3690.result = true := by decide +kernel
theorem ok3690 : Done EdenMoment.prices 3690 := ⟨Bundle0461.v2,pk3690,check3690⟩

private noncomputable def pk3691 : Packet EdenMoment.prices 3691 Bundle0461.v3 :=
  witness% EdenMoment.prices 3691 Zone461.valid3 Bundle0461.v3
private theorem check3691 : test 3691 Bundle0461.v3 (EdenMoment.prices 3691) pk3691.result = true := by decide +kernel
theorem ok3691 : Done EdenMoment.prices 3691 := ⟨Bundle0461.v3,pk3691,check3691⟩
theorem ready : Complete prices 3688 3692 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3688) (EdenMoment.single ok3689)) (EdenMoment.merge (EdenMoment.single ok3690) (EdenMoment.single ok3691)))
end TiltSeg0922
#print axioms TiltSeg0922.ready
