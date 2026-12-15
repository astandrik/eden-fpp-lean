import TiltDB
import TiltImport
import Zone0434
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0869

private noncomputable def pk3476 : Packet EdenMoment.prices 3476 Bundle0434.v4 :=
  witness% EdenMoment.prices 3476 Zone434.valid4 Bundle0434.v4
private theorem check3476 : test 3476 Bundle0434.v4 (EdenMoment.prices 3476) pk3476.result = true := by decide +kernel
theorem ok3476 : Done EdenMoment.prices 3476 := ⟨Bundle0434.v4,pk3476,check3476⟩

private noncomputable def pk3477 : Packet EdenMoment.prices 3477 Bundle0434.v5 :=
  witness% EdenMoment.prices 3477 Zone434.valid5 Bundle0434.v5
private theorem check3477 : test 3477 Bundle0434.v5 (EdenMoment.prices 3477) pk3477.result = true := by decide +kernel
theorem ok3477 : Done EdenMoment.prices 3477 := ⟨Bundle0434.v5,pk3477,check3477⟩

private noncomputable def pk3478 : Packet EdenMoment.prices 3478 Bundle0434.v6 :=
  witness% EdenMoment.prices 3478 Zone434.valid6 Bundle0434.v6
private theorem check3478 : test 3478 Bundle0434.v6 (EdenMoment.prices 3478) pk3478.result = true := by decide +kernel
theorem ok3478 : Done EdenMoment.prices 3478 := ⟨Bundle0434.v6,pk3478,check3478⟩

private noncomputable def pk3479 : Packet EdenMoment.prices 3479 Bundle0434.v7 :=
  witness% EdenMoment.prices 3479 Zone434.valid7 Bundle0434.v7
private theorem check3479 : test 3479 Bundle0434.v7 (EdenMoment.prices 3479) pk3479.result = true := by decide +kernel
theorem ok3479 : Done EdenMoment.prices 3479 := ⟨Bundle0434.v7,pk3479,check3479⟩
theorem ready : Complete prices 3476 3480 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3476) (EdenMoment.single ok3477)) (EdenMoment.merge (EdenMoment.single ok3478) (EdenMoment.single ok3479)))
end TiltSeg0869
#print axioms TiltSeg0869.ready
