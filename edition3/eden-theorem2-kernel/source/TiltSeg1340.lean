import TiltDB
import TiltImport
import Zone0670
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1340

private noncomputable def pk5360 : Packet EdenMoment.prices 5360 Bundle0670.v0 :=
  witness% EdenMoment.prices 5360 Zone670.valid0 Bundle0670.v0
private theorem check5360 : test 5360 Bundle0670.v0 (EdenMoment.prices 5360) pk5360.result = true := by decide +kernel
theorem ok5360 : Done EdenMoment.prices 5360 := ⟨Bundle0670.v0,pk5360,check5360⟩

private noncomputable def pk5361 : Packet EdenMoment.prices 5361 Bundle0670.v1 :=
  witness% EdenMoment.prices 5361 Zone670.valid1 Bundle0670.v1
private theorem check5361 : test 5361 Bundle0670.v1 (EdenMoment.prices 5361) pk5361.result = true := by decide +kernel
theorem ok5361 : Done EdenMoment.prices 5361 := ⟨Bundle0670.v1,pk5361,check5361⟩

private noncomputable def pk5362 : Packet EdenMoment.prices 5362 Bundle0670.v2 :=
  witness% EdenMoment.prices 5362 Zone670.valid2 Bundle0670.v2
private theorem check5362 : test 5362 Bundle0670.v2 (EdenMoment.prices 5362) pk5362.result = true := by decide +kernel
theorem ok5362 : Done EdenMoment.prices 5362 := ⟨Bundle0670.v2,pk5362,check5362⟩

private noncomputable def pk5363 : Packet EdenMoment.prices 5363 Bundle0670.v3 :=
  witness% EdenMoment.prices 5363 Zone670.valid3 Bundle0670.v3
private theorem check5363 : test 5363 Bundle0670.v3 (EdenMoment.prices 5363) pk5363.result = true := by decide +kernel
theorem ok5363 : Done EdenMoment.prices 5363 := ⟨Bundle0670.v3,pk5363,check5363⟩
theorem ready : Complete prices 5360 5364 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5360) (EdenMoment.single ok5361)) (EdenMoment.merge (EdenMoment.single ok5362) (EdenMoment.single ok5363)))
end TiltSeg1340
#print axioms TiltSeg1340.ready
