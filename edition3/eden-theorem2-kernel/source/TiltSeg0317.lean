import TiltDB
import TiltImport
import Zone0158
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0317

private noncomputable def pk1268 : Packet EdenMoment.prices 1268 Bundle0158.v4 :=
  witness% EdenMoment.prices 1268 Zone158.valid4 Bundle0158.v4
private theorem check1268 : test 1268 Bundle0158.v4 (EdenMoment.prices 1268) pk1268.result = true := by decide +kernel
theorem ok1268 : Done EdenMoment.prices 1268 := ⟨Bundle0158.v4,pk1268,check1268⟩

private noncomputable def pk1269 : Packet EdenMoment.prices 1269 Bundle0158.v5 :=
  witness% EdenMoment.prices 1269 Zone158.valid5 Bundle0158.v5
private theorem check1269 : test 1269 Bundle0158.v5 (EdenMoment.prices 1269) pk1269.result = true := by decide +kernel
theorem ok1269 : Done EdenMoment.prices 1269 := ⟨Bundle0158.v5,pk1269,check1269⟩

private noncomputable def pk1270 : Packet EdenMoment.prices 1270 Bundle0158.v6 :=
  witness% EdenMoment.prices 1270 Zone158.valid6 Bundle0158.v6
private theorem check1270 : test 1270 Bundle0158.v6 (EdenMoment.prices 1270) pk1270.result = true := by decide +kernel
theorem ok1270 : Done EdenMoment.prices 1270 := ⟨Bundle0158.v6,pk1270,check1270⟩

private noncomputable def pk1271 : Packet EdenMoment.prices 1271 Bundle0158.v7 :=
  witness% EdenMoment.prices 1271 Zone158.valid7 Bundle0158.v7
private theorem check1271 : test 1271 Bundle0158.v7 (EdenMoment.prices 1271) pk1271.result = true := by decide +kernel
theorem ok1271 : Done EdenMoment.prices 1271 := ⟨Bundle0158.v7,pk1271,check1271⟩
theorem ready : Complete prices 1268 1272 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1268) (EdenMoment.single ok1269)) (EdenMoment.merge (EdenMoment.single ok1270) (EdenMoment.single ok1271)))
end TiltSeg0317
#print axioms TiltSeg0317.ready
