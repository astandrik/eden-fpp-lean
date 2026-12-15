import TiltDB
import TiltImport
import Zone0311
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0622

private noncomputable def pk2488 : Packet EdenMoment.prices 2488 Bundle0311.v0 :=
  witness% EdenMoment.prices 2488 Zone311.valid0 Bundle0311.v0
private theorem check2488 : test 2488 Bundle0311.v0 (EdenMoment.prices 2488) pk2488.result = true := by decide +kernel
theorem ok2488 : Done EdenMoment.prices 2488 := ⟨Bundle0311.v0,pk2488,check2488⟩

private noncomputable def pk2489 : Packet EdenMoment.prices 2489 Bundle0311.v1 :=
  witness% EdenMoment.prices 2489 Zone311.valid1 Bundle0311.v1
private theorem check2489 : test 2489 Bundle0311.v1 (EdenMoment.prices 2489) pk2489.result = true := by decide +kernel
theorem ok2489 : Done EdenMoment.prices 2489 := ⟨Bundle0311.v1,pk2489,check2489⟩

private noncomputable def pk2490 : Packet EdenMoment.prices 2490 Bundle0311.v2 :=
  witness% EdenMoment.prices 2490 Zone311.valid2 Bundle0311.v2
private theorem check2490 : test 2490 Bundle0311.v2 (EdenMoment.prices 2490) pk2490.result = true := by decide +kernel
theorem ok2490 : Done EdenMoment.prices 2490 := ⟨Bundle0311.v2,pk2490,check2490⟩

private noncomputable def pk2491 : Packet EdenMoment.prices 2491 Bundle0311.v3 :=
  witness% EdenMoment.prices 2491 Zone311.valid3 Bundle0311.v3
private theorem check2491 : test 2491 Bundle0311.v3 (EdenMoment.prices 2491) pk2491.result = true := by decide +kernel
theorem ok2491 : Done EdenMoment.prices 2491 := ⟨Bundle0311.v3,pk2491,check2491⟩
theorem ready : Complete prices 2488 2492 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2488) (EdenMoment.single ok2489)) (EdenMoment.merge (EdenMoment.single ok2490) (EdenMoment.single ok2491)))
end TiltSeg0622
#print axioms TiltSeg0622.ready
