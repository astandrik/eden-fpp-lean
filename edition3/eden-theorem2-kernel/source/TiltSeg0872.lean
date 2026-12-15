import TiltDB
import TiltImport
import Zone0436
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0872

private noncomputable def pk3488 : Packet EdenMoment.prices 3488 Bundle0436.v0 :=
  witness% EdenMoment.prices 3488 Zone436.valid0 Bundle0436.v0
private theorem check3488 : test 3488 Bundle0436.v0 (EdenMoment.prices 3488) pk3488.result = true := by decide +kernel
theorem ok3488 : Done EdenMoment.prices 3488 := ⟨Bundle0436.v0,pk3488,check3488⟩

private noncomputable def pk3489 : Packet EdenMoment.prices 3489 Bundle0436.v1 :=
  witness% EdenMoment.prices 3489 Zone436.valid1 Bundle0436.v1
private theorem check3489 : test 3489 Bundle0436.v1 (EdenMoment.prices 3489) pk3489.result = true := by decide +kernel
theorem ok3489 : Done EdenMoment.prices 3489 := ⟨Bundle0436.v1,pk3489,check3489⟩

private noncomputable def pk3490 : Packet EdenMoment.prices 3490 Bundle0436.v2 :=
  witness% EdenMoment.prices 3490 Zone436.valid2 Bundle0436.v2
private theorem check3490 : test 3490 Bundle0436.v2 (EdenMoment.prices 3490) pk3490.result = true := by decide +kernel
theorem ok3490 : Done EdenMoment.prices 3490 := ⟨Bundle0436.v2,pk3490,check3490⟩

private noncomputable def pk3491 : Packet EdenMoment.prices 3491 Bundle0436.v3 :=
  witness% EdenMoment.prices 3491 Zone436.valid3 Bundle0436.v3
private theorem check3491 : test 3491 Bundle0436.v3 (EdenMoment.prices 3491) pk3491.result = true := by decide +kernel
theorem ok3491 : Done EdenMoment.prices 3491 := ⟨Bundle0436.v3,pk3491,check3491⟩
theorem ready : Complete prices 3488 3492 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3488) (EdenMoment.single ok3489)) (EdenMoment.merge (EdenMoment.single ok3490) (EdenMoment.single ok3491)))
end TiltSeg0872
#print axioms TiltSeg0872.ready
