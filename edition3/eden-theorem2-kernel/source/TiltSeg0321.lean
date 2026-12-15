import TiltDB
import TiltImport
import Zone0160
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0321

private noncomputable def pk1284 : Packet EdenMoment.prices 1284 Bundle0160.v4 :=
  witness% EdenMoment.prices 1284 Zone160.valid4 Bundle0160.v4
private theorem check1284 : test 1284 Bundle0160.v4 (EdenMoment.prices 1284) pk1284.result = true := by decide +kernel
theorem ok1284 : Done EdenMoment.prices 1284 := ⟨Bundle0160.v4,pk1284,check1284⟩

private noncomputable def pk1285 : Packet EdenMoment.prices 1285 Bundle0160.v5 :=
  witness% EdenMoment.prices 1285 Zone160.valid5 Bundle0160.v5
private theorem check1285 : test 1285 Bundle0160.v5 (EdenMoment.prices 1285) pk1285.result = true := by decide +kernel
theorem ok1285 : Done EdenMoment.prices 1285 := ⟨Bundle0160.v5,pk1285,check1285⟩

private noncomputable def pk1286 : Packet EdenMoment.prices 1286 Bundle0160.v6 :=
  witness% EdenMoment.prices 1286 Zone160.valid6 Bundle0160.v6
private theorem check1286 : test 1286 Bundle0160.v6 (EdenMoment.prices 1286) pk1286.result = true := by decide +kernel
theorem ok1286 : Done EdenMoment.prices 1286 := ⟨Bundle0160.v6,pk1286,check1286⟩

private noncomputable def pk1287 : Packet EdenMoment.prices 1287 Bundle0160.v7 :=
  witness% EdenMoment.prices 1287 Zone160.valid7 Bundle0160.v7
private theorem check1287 : test 1287 Bundle0160.v7 (EdenMoment.prices 1287) pk1287.result = true := by decide +kernel
theorem ok1287 : Done EdenMoment.prices 1287 := ⟨Bundle0160.v7,pk1287,check1287⟩
theorem ready : Complete prices 1284 1288 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1284) (EdenMoment.single ok1285)) (EdenMoment.merge (EdenMoment.single ok1286) (EdenMoment.single ok1287)))
end TiltSeg0321
#print axioms TiltSeg0321.ready
