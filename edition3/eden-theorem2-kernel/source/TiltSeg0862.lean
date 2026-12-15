import TiltDB
import TiltImport
import Zone0431
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0862

private noncomputable def pk3448 : Packet EdenMoment.prices 3448 Bundle0431.v0 :=
  witness% EdenMoment.prices 3448 Zone431.valid0 Bundle0431.v0
private theorem check3448 : test 3448 Bundle0431.v0 (EdenMoment.prices 3448) pk3448.result = true := by decide +kernel
theorem ok3448 : Done EdenMoment.prices 3448 := ⟨Bundle0431.v0,pk3448,check3448⟩

private noncomputable def pk3449 : Packet EdenMoment.prices 3449 Bundle0431.v1 :=
  witness% EdenMoment.prices 3449 Zone431.valid1 Bundle0431.v1
private theorem check3449 : test 3449 Bundle0431.v1 (EdenMoment.prices 3449) pk3449.result = true := by decide +kernel
theorem ok3449 : Done EdenMoment.prices 3449 := ⟨Bundle0431.v1,pk3449,check3449⟩

private noncomputable def pk3450 : Packet EdenMoment.prices 3450 Bundle0431.v2 :=
  witness% EdenMoment.prices 3450 Zone431.valid2 Bundle0431.v2
private theorem check3450 : test 3450 Bundle0431.v2 (EdenMoment.prices 3450) pk3450.result = true := by decide +kernel
theorem ok3450 : Done EdenMoment.prices 3450 := ⟨Bundle0431.v2,pk3450,check3450⟩

private noncomputable def pk3451 : Packet EdenMoment.prices 3451 Bundle0431.v3 :=
  witness% EdenMoment.prices 3451 Zone431.valid3 Bundle0431.v3
private theorem check3451 : test 3451 Bundle0431.v3 (EdenMoment.prices 3451) pk3451.result = true := by decide +kernel
theorem ok3451 : Done EdenMoment.prices 3451 := ⟨Bundle0431.v3,pk3451,check3451⟩
theorem ready : Complete prices 3448 3452 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3448) (EdenMoment.single ok3449)) (EdenMoment.merge (EdenMoment.single ok3450) (EdenMoment.single ok3451)))
end TiltSeg0862
#print axioms TiltSeg0862.ready
