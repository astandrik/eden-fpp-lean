import TiltDB
import TiltImport
import Zone0388
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0776

private noncomputable def pk3104 : Packet EdenMoment.prices 3104 Bundle0388.v0 :=
  witness% EdenMoment.prices 3104 Zone388.valid0 Bundle0388.v0
private theorem check3104 : test 3104 Bundle0388.v0 (EdenMoment.prices 3104) pk3104.result = true := by decide +kernel
theorem ok3104 : Done EdenMoment.prices 3104 := ⟨Bundle0388.v0,pk3104,check3104⟩

private noncomputable def pk3105 : Packet EdenMoment.prices 3105 Bundle0388.v1 :=
  witness% EdenMoment.prices 3105 Zone388.valid1 Bundle0388.v1
private theorem check3105 : test 3105 Bundle0388.v1 (EdenMoment.prices 3105) pk3105.result = true := by decide +kernel
theorem ok3105 : Done EdenMoment.prices 3105 := ⟨Bundle0388.v1,pk3105,check3105⟩

private noncomputable def pk3106 : Packet EdenMoment.prices 3106 Bundle0388.v2 :=
  witness% EdenMoment.prices 3106 Zone388.valid2 Bundle0388.v2
private theorem check3106 : test 3106 Bundle0388.v2 (EdenMoment.prices 3106) pk3106.result = true := by decide +kernel
theorem ok3106 : Done EdenMoment.prices 3106 := ⟨Bundle0388.v2,pk3106,check3106⟩

private noncomputable def pk3107 : Packet EdenMoment.prices 3107 Bundle0388.v3 :=
  witness% EdenMoment.prices 3107 Zone388.valid3 Bundle0388.v3
private theorem check3107 : test 3107 Bundle0388.v3 (EdenMoment.prices 3107) pk3107.result = true := by decide +kernel
theorem ok3107 : Done EdenMoment.prices 3107 := ⟨Bundle0388.v3,pk3107,check3107⟩
theorem ready : Complete prices 3104 3108 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3104) (EdenMoment.single ok3105)) (EdenMoment.merge (EdenMoment.single ok3106) (EdenMoment.single ok3107)))
end TiltSeg0776
#print axioms TiltSeg0776.ready
