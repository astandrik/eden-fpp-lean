import TiltDB
import TiltImport
import Zone0394
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0788

private noncomputable def pk3152 : Packet EdenMoment.prices 3152 Bundle0394.v0 :=
  witness% EdenMoment.prices 3152 Zone394.valid0 Bundle0394.v0
private theorem check3152 : test 3152 Bundle0394.v0 (EdenMoment.prices 3152) pk3152.result = true := by decide +kernel
theorem ok3152 : Done EdenMoment.prices 3152 := ⟨Bundle0394.v0,pk3152,check3152⟩

private noncomputable def pk3153 : Packet EdenMoment.prices 3153 Bundle0394.v1 :=
  witness% EdenMoment.prices 3153 Zone394.valid1 Bundle0394.v1
private theorem check3153 : test 3153 Bundle0394.v1 (EdenMoment.prices 3153) pk3153.result = true := by decide +kernel
theorem ok3153 : Done EdenMoment.prices 3153 := ⟨Bundle0394.v1,pk3153,check3153⟩

private noncomputable def pk3154 : Packet EdenMoment.prices 3154 Bundle0394.v2 :=
  witness% EdenMoment.prices 3154 Zone394.valid2 Bundle0394.v2
private theorem check3154 : test 3154 Bundle0394.v2 (EdenMoment.prices 3154) pk3154.result = true := by decide +kernel
theorem ok3154 : Done EdenMoment.prices 3154 := ⟨Bundle0394.v2,pk3154,check3154⟩

private noncomputable def pk3155 : Packet EdenMoment.prices 3155 Bundle0394.v3 :=
  witness% EdenMoment.prices 3155 Zone394.valid3 Bundle0394.v3
private theorem check3155 : test 3155 Bundle0394.v3 (EdenMoment.prices 3155) pk3155.result = true := by decide +kernel
theorem ok3155 : Done EdenMoment.prices 3155 := ⟨Bundle0394.v3,pk3155,check3155⟩
theorem ready : Complete prices 3152 3156 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3152) (EdenMoment.single ok3153)) (EdenMoment.merge (EdenMoment.single ok3154) (EdenMoment.single ok3155)))
end TiltSeg0788
#print axioms TiltSeg0788.ready
