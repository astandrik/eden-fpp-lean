import TiltDB
import TiltImport
import Zone0298
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0596

private noncomputable def pk2384 : Packet EdenMoment.prices 2384 Bundle0298.v0 :=
  witness% EdenMoment.prices 2384 Zone298.valid0 Bundle0298.v0
private theorem check2384 : test 2384 Bundle0298.v0 (EdenMoment.prices 2384) pk2384.result = true := by decide +kernel
theorem ok2384 : Done EdenMoment.prices 2384 := ⟨Bundle0298.v0,pk2384,check2384⟩

private noncomputable def pk2385 : Packet EdenMoment.prices 2385 Bundle0298.v1 :=
  witness% EdenMoment.prices 2385 Zone298.valid1 Bundle0298.v1
private theorem check2385 : test 2385 Bundle0298.v1 (EdenMoment.prices 2385) pk2385.result = true := by decide +kernel
theorem ok2385 : Done EdenMoment.prices 2385 := ⟨Bundle0298.v1,pk2385,check2385⟩

private noncomputable def pk2386 : Packet EdenMoment.prices 2386 Bundle0298.v2 :=
  witness% EdenMoment.prices 2386 Zone298.valid2 Bundle0298.v2
private theorem check2386 : test 2386 Bundle0298.v2 (EdenMoment.prices 2386) pk2386.result = true := by decide +kernel
theorem ok2386 : Done EdenMoment.prices 2386 := ⟨Bundle0298.v2,pk2386,check2386⟩

private noncomputable def pk2387 : Packet EdenMoment.prices 2387 Bundle0298.v3 :=
  witness% EdenMoment.prices 2387 Zone298.valid3 Bundle0298.v3
private theorem check2387 : test 2387 Bundle0298.v3 (EdenMoment.prices 2387) pk2387.result = true := by decide +kernel
theorem ok2387 : Done EdenMoment.prices 2387 := ⟨Bundle0298.v3,pk2387,check2387⟩
theorem ready : Complete prices 2384 2388 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2384) (EdenMoment.single ok2385)) (EdenMoment.merge (EdenMoment.single ok2386) (EdenMoment.single ok2387)))
end TiltSeg0596
#print axioms TiltSeg0596.ready
