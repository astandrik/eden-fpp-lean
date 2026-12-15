import TiltDB
import TiltImport
import Zone0175
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0351

private noncomputable def pk1404 : Packet EdenMoment.prices 1404 Bundle0175.v4 :=
  witness% EdenMoment.prices 1404 Zone175.valid4 Bundle0175.v4
private theorem check1404 : test 1404 Bundle0175.v4 (EdenMoment.prices 1404) pk1404.result = true := by decide +kernel
theorem ok1404 : Done EdenMoment.prices 1404 := ⟨Bundle0175.v4,pk1404,check1404⟩

private noncomputable def pk1405 : Packet EdenMoment.prices 1405 Bundle0175.v5 :=
  witness% EdenMoment.prices 1405 Zone175.valid5 Bundle0175.v5
private theorem check1405 : test 1405 Bundle0175.v5 (EdenMoment.prices 1405) pk1405.result = true := by decide +kernel
theorem ok1405 : Done EdenMoment.prices 1405 := ⟨Bundle0175.v5,pk1405,check1405⟩

private noncomputable def pk1406 : Packet EdenMoment.prices 1406 Bundle0175.v6 :=
  witness% EdenMoment.prices 1406 Zone175.valid6 Bundle0175.v6
private theorem check1406 : test 1406 Bundle0175.v6 (EdenMoment.prices 1406) pk1406.result = true := by decide +kernel
theorem ok1406 : Done EdenMoment.prices 1406 := ⟨Bundle0175.v6,pk1406,check1406⟩

private noncomputable def pk1407 : Packet EdenMoment.prices 1407 Bundle0175.v7 :=
  witness% EdenMoment.prices 1407 Zone175.valid7 Bundle0175.v7
private theorem check1407 : test 1407 Bundle0175.v7 (EdenMoment.prices 1407) pk1407.result = true := by decide +kernel
theorem ok1407 : Done EdenMoment.prices 1407 := ⟨Bundle0175.v7,pk1407,check1407⟩
theorem ready : Complete prices 1404 1408 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1404) (EdenMoment.single ok1405)) (EdenMoment.merge (EdenMoment.single ok1406) (EdenMoment.single ok1407)))
end TiltSeg0351
#print axioms TiltSeg0351.ready
