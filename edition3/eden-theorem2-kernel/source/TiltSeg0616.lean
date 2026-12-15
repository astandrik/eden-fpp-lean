import TiltDB
import TiltImport
import Zone0308
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0616

private noncomputable def pk2464 : Packet EdenMoment.prices 2464 Bundle0308.v0 :=
  witness% EdenMoment.prices 2464 Zone308.valid0 Bundle0308.v0
private theorem check2464 : test 2464 Bundle0308.v0 (EdenMoment.prices 2464) pk2464.result = true := by decide +kernel
theorem ok2464 : Done EdenMoment.prices 2464 := ⟨Bundle0308.v0,pk2464,check2464⟩

private noncomputable def pk2465 : Packet EdenMoment.prices 2465 Bundle0308.v1 :=
  witness% EdenMoment.prices 2465 Zone308.valid1 Bundle0308.v1
private theorem check2465 : test 2465 Bundle0308.v1 (EdenMoment.prices 2465) pk2465.result = true := by decide +kernel
theorem ok2465 : Done EdenMoment.prices 2465 := ⟨Bundle0308.v1,pk2465,check2465⟩

private noncomputable def pk2466 : Packet EdenMoment.prices 2466 Bundle0308.v2 :=
  witness% EdenMoment.prices 2466 Zone308.valid2 Bundle0308.v2
private theorem check2466 : test 2466 Bundle0308.v2 (EdenMoment.prices 2466) pk2466.result = true := by decide +kernel
theorem ok2466 : Done EdenMoment.prices 2466 := ⟨Bundle0308.v2,pk2466,check2466⟩

private noncomputable def pk2467 : Packet EdenMoment.prices 2467 Bundle0308.v3 :=
  witness% EdenMoment.prices 2467 Zone308.valid3 Bundle0308.v3
private theorem check2467 : test 2467 Bundle0308.v3 (EdenMoment.prices 2467) pk2467.result = true := by decide +kernel
theorem ok2467 : Done EdenMoment.prices 2467 := ⟨Bundle0308.v3,pk2467,check2467⟩
theorem ready : Complete prices 2464 2468 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2464) (EdenMoment.single ok2465)) (EdenMoment.merge (EdenMoment.single ok2466) (EdenMoment.single ok2467)))
end TiltSeg0616
#print axioms TiltSeg0616.ready
