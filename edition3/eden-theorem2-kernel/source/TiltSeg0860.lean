import TiltDB
import TiltImport
import Zone0430
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0860

private noncomputable def pk3440 : Packet EdenMoment.prices 3440 Bundle0430.v0 :=
  witness% EdenMoment.prices 3440 Zone430.valid0 Bundle0430.v0
private theorem check3440 : test 3440 Bundle0430.v0 (EdenMoment.prices 3440) pk3440.result = true := by decide +kernel
theorem ok3440 : Done EdenMoment.prices 3440 := ⟨Bundle0430.v0,pk3440,check3440⟩

private noncomputable def pk3441 : Packet EdenMoment.prices 3441 Bundle0430.v1 :=
  witness% EdenMoment.prices 3441 Zone430.valid1 Bundle0430.v1
private theorem check3441 : test 3441 Bundle0430.v1 (EdenMoment.prices 3441) pk3441.result = true := by decide +kernel
theorem ok3441 : Done EdenMoment.prices 3441 := ⟨Bundle0430.v1,pk3441,check3441⟩

private noncomputable def pk3442 : Packet EdenMoment.prices 3442 Bundle0430.v2 :=
  witness% EdenMoment.prices 3442 Zone430.valid2 Bundle0430.v2
private theorem check3442 : test 3442 Bundle0430.v2 (EdenMoment.prices 3442) pk3442.result = true := by decide +kernel
theorem ok3442 : Done EdenMoment.prices 3442 := ⟨Bundle0430.v2,pk3442,check3442⟩

private noncomputable def pk3443 : Packet EdenMoment.prices 3443 Bundle0430.v3 :=
  witness% EdenMoment.prices 3443 Zone430.valid3 Bundle0430.v3
private theorem check3443 : test 3443 Bundle0430.v3 (EdenMoment.prices 3443) pk3443.result = true := by decide +kernel
theorem ok3443 : Done EdenMoment.prices 3443 := ⟨Bundle0430.v3,pk3443,check3443⟩
theorem ready : Complete prices 3440 3444 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3440) (EdenMoment.single ok3441)) (EdenMoment.merge (EdenMoment.single ok3442) (EdenMoment.single ok3443)))
end TiltSeg0860
#print axioms TiltSeg0860.ready
