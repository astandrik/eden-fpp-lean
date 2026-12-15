import TiltDB
import TiltImport
import Zone0160
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0320

private noncomputable def pk1280 : Packet EdenMoment.prices 1280 Bundle0160.v0 :=
  witness% EdenMoment.prices 1280 Zone160.valid0 Bundle0160.v0
private theorem check1280 : test 1280 Bundle0160.v0 (EdenMoment.prices 1280) pk1280.result = true := by decide +kernel
theorem ok1280 : Done EdenMoment.prices 1280 := ⟨Bundle0160.v0,pk1280,check1280⟩

private noncomputable def pk1281 : Packet EdenMoment.prices 1281 Bundle0160.v1 :=
  witness% EdenMoment.prices 1281 Zone160.valid1 Bundle0160.v1
private theorem check1281 : test 1281 Bundle0160.v1 (EdenMoment.prices 1281) pk1281.result = true := by decide +kernel
theorem ok1281 : Done EdenMoment.prices 1281 := ⟨Bundle0160.v1,pk1281,check1281⟩

private noncomputable def pk1282 : Packet EdenMoment.prices 1282 Bundle0160.v2 :=
  witness% EdenMoment.prices 1282 Zone160.valid2 Bundle0160.v2
private theorem check1282 : test 1282 Bundle0160.v2 (EdenMoment.prices 1282) pk1282.result = true := by decide +kernel
theorem ok1282 : Done EdenMoment.prices 1282 := ⟨Bundle0160.v2,pk1282,check1282⟩

private noncomputable def pk1283 : Packet EdenMoment.prices 1283 Bundle0160.v3 :=
  witness% EdenMoment.prices 1283 Zone160.valid3 Bundle0160.v3
private theorem check1283 : test 1283 Bundle0160.v3 (EdenMoment.prices 1283) pk1283.result = true := by decide +kernel
theorem ok1283 : Done EdenMoment.prices 1283 := ⟨Bundle0160.v3,pk1283,check1283⟩
theorem ready : Complete prices 1280 1284 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1280) (EdenMoment.single ok1281)) (EdenMoment.merge (EdenMoment.single ok1282) (EdenMoment.single ok1283)))
end TiltSeg0320
#print axioms TiltSeg0320.ready
