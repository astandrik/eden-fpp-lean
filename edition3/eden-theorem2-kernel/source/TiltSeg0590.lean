import TiltDB
import TiltImport
import Zone0295
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0590

private noncomputable def pk2360 : Packet EdenMoment.prices 2360 Bundle0295.v0 :=
  witness% EdenMoment.prices 2360 Zone295.valid0 Bundle0295.v0
private theorem check2360 : test 2360 Bundle0295.v0 (EdenMoment.prices 2360) pk2360.result = true := by decide +kernel
theorem ok2360 : Done EdenMoment.prices 2360 := ⟨Bundle0295.v0,pk2360,check2360⟩

private noncomputable def pk2361 : Packet EdenMoment.prices 2361 Bundle0295.v1 :=
  witness% EdenMoment.prices 2361 Zone295.valid1 Bundle0295.v1
private theorem check2361 : test 2361 Bundle0295.v1 (EdenMoment.prices 2361) pk2361.result = true := by decide +kernel
theorem ok2361 : Done EdenMoment.prices 2361 := ⟨Bundle0295.v1,pk2361,check2361⟩

private noncomputable def pk2362 : Packet EdenMoment.prices 2362 Bundle0295.v2 :=
  witness% EdenMoment.prices 2362 Zone295.valid2 Bundle0295.v2
private theorem check2362 : test 2362 Bundle0295.v2 (EdenMoment.prices 2362) pk2362.result = true := by decide +kernel
theorem ok2362 : Done EdenMoment.prices 2362 := ⟨Bundle0295.v2,pk2362,check2362⟩

private noncomputable def pk2363 : Packet EdenMoment.prices 2363 Bundle0295.v3 :=
  witness% EdenMoment.prices 2363 Zone295.valid3 Bundle0295.v3
private theorem check2363 : test 2363 Bundle0295.v3 (EdenMoment.prices 2363) pk2363.result = true := by decide +kernel
theorem ok2363 : Done EdenMoment.prices 2363 := ⟨Bundle0295.v3,pk2363,check2363⟩
theorem ready : Complete prices 2360 2364 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2360) (EdenMoment.single ok2361)) (EdenMoment.merge (EdenMoment.single ok2362) (EdenMoment.single ok2363)))
end TiltSeg0590
#print axioms TiltSeg0590.ready
