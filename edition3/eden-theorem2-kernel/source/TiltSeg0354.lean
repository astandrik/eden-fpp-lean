import TiltDB
import TiltImport
import Zone0177
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0354

private noncomputable def pk1416 : Packet EdenMoment.prices 1416 Bundle0177.v0 :=
  witness% EdenMoment.prices 1416 Zone177.valid0 Bundle0177.v0
private theorem check1416 : test 1416 Bundle0177.v0 (EdenMoment.prices 1416) pk1416.result = true := by decide +kernel
theorem ok1416 : Done EdenMoment.prices 1416 := ⟨Bundle0177.v0,pk1416,check1416⟩

private noncomputable def pk1417 : Packet EdenMoment.prices 1417 Bundle0177.v1 :=
  witness% EdenMoment.prices 1417 Zone177.valid1 Bundle0177.v1
private theorem check1417 : test 1417 Bundle0177.v1 (EdenMoment.prices 1417) pk1417.result = true := by decide +kernel
theorem ok1417 : Done EdenMoment.prices 1417 := ⟨Bundle0177.v1,pk1417,check1417⟩

private noncomputable def pk1418 : Packet EdenMoment.prices 1418 Bundle0177.v2 :=
  witness% EdenMoment.prices 1418 Zone177.valid2 Bundle0177.v2
private theorem check1418 : test 1418 Bundle0177.v2 (EdenMoment.prices 1418) pk1418.result = true := by decide +kernel
theorem ok1418 : Done EdenMoment.prices 1418 := ⟨Bundle0177.v2,pk1418,check1418⟩

private noncomputable def pk1419 : Packet EdenMoment.prices 1419 Bundle0177.v3 :=
  witness% EdenMoment.prices 1419 Zone177.valid3 Bundle0177.v3
private theorem check1419 : test 1419 Bundle0177.v3 (EdenMoment.prices 1419) pk1419.result = true := by decide +kernel
theorem ok1419 : Done EdenMoment.prices 1419 := ⟨Bundle0177.v3,pk1419,check1419⟩
theorem ready : Complete prices 1416 1420 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1416) (EdenMoment.single ok1417)) (EdenMoment.merge (EdenMoment.single ok1418) (EdenMoment.single ok1419)))
end TiltSeg0354
#print axioms TiltSeg0354.ready
