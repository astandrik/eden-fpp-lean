import TiltDB
import TiltImport
import Zone0433
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0866

private noncomputable def pk3464 : Packet EdenMoment.prices 3464 Bundle0433.v0 :=
  witness% EdenMoment.prices 3464 Zone433.valid0 Bundle0433.v0
private theorem check3464 : test 3464 Bundle0433.v0 (EdenMoment.prices 3464) pk3464.result = true := by decide +kernel
theorem ok3464 : Done EdenMoment.prices 3464 := ⟨Bundle0433.v0,pk3464,check3464⟩

private noncomputable def pk3465 : Packet EdenMoment.prices 3465 Bundle0433.v1 :=
  witness% EdenMoment.prices 3465 Zone433.valid1 Bundle0433.v1
private theorem check3465 : test 3465 Bundle0433.v1 (EdenMoment.prices 3465) pk3465.result = true := by decide +kernel
theorem ok3465 : Done EdenMoment.prices 3465 := ⟨Bundle0433.v1,pk3465,check3465⟩

private noncomputable def pk3466 : Packet EdenMoment.prices 3466 Bundle0433.v2 :=
  witness% EdenMoment.prices 3466 Zone433.valid2 Bundle0433.v2
private theorem check3466 : test 3466 Bundle0433.v2 (EdenMoment.prices 3466) pk3466.result = true := by decide +kernel
theorem ok3466 : Done EdenMoment.prices 3466 := ⟨Bundle0433.v2,pk3466,check3466⟩

private noncomputable def pk3467 : Packet EdenMoment.prices 3467 Bundle0433.v3 :=
  witness% EdenMoment.prices 3467 Zone433.valid3 Bundle0433.v3
private theorem check3467 : test 3467 Bundle0433.v3 (EdenMoment.prices 3467) pk3467.result = true := by decide +kernel
theorem ok3467 : Done EdenMoment.prices 3467 := ⟨Bundle0433.v3,pk3467,check3467⟩
theorem ready : Complete prices 3464 3468 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3464) (EdenMoment.single ok3465)) (EdenMoment.merge (EdenMoment.single ok3466) (EdenMoment.single ok3467)))
end TiltSeg0866
#print axioms TiltSeg0866.ready
