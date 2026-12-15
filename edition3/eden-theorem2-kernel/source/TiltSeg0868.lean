import TiltDB
import TiltImport
import Zone0434
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0868

private noncomputable def pk3472 : Packet EdenMoment.prices 3472 Bundle0434.v0 :=
  witness% EdenMoment.prices 3472 Zone434.valid0 Bundle0434.v0
private theorem check3472 : test 3472 Bundle0434.v0 (EdenMoment.prices 3472) pk3472.result = true := by decide +kernel
theorem ok3472 : Done EdenMoment.prices 3472 := ⟨Bundle0434.v0,pk3472,check3472⟩

private noncomputable def pk3473 : Packet EdenMoment.prices 3473 Bundle0434.v1 :=
  witness% EdenMoment.prices 3473 Zone434.valid1 Bundle0434.v1
private theorem check3473 : test 3473 Bundle0434.v1 (EdenMoment.prices 3473) pk3473.result = true := by decide +kernel
theorem ok3473 : Done EdenMoment.prices 3473 := ⟨Bundle0434.v1,pk3473,check3473⟩

private noncomputable def pk3474 : Packet EdenMoment.prices 3474 Bundle0434.v2 :=
  witness% EdenMoment.prices 3474 Zone434.valid2 Bundle0434.v2
private theorem check3474 : test 3474 Bundle0434.v2 (EdenMoment.prices 3474) pk3474.result = true := by decide +kernel
theorem ok3474 : Done EdenMoment.prices 3474 := ⟨Bundle0434.v2,pk3474,check3474⟩

private noncomputable def pk3475 : Packet EdenMoment.prices 3475 Bundle0434.v3 :=
  witness% EdenMoment.prices 3475 Zone434.valid3 Bundle0434.v3
private theorem check3475 : test 3475 Bundle0434.v3 (EdenMoment.prices 3475) pk3475.result = true := by decide +kernel
theorem ok3475 : Done EdenMoment.prices 3475 := ⟨Bundle0434.v3,pk3475,check3475⟩
theorem ready : Complete prices 3472 3476 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3472) (EdenMoment.single ok3473)) (EdenMoment.merge (EdenMoment.single ok3474) (EdenMoment.single ok3475)))
end TiltSeg0868
#print axioms TiltSeg0868.ready
