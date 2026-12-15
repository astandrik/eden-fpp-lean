import TiltDB
import TiltImport
import Zone0283
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0567

private noncomputable def pk2268 : Packet EdenMoment.prices 2268 Bundle0283.v4 :=
  witness% EdenMoment.prices 2268 Zone283.valid4 Bundle0283.v4
private theorem check2268 : test 2268 Bundle0283.v4 (EdenMoment.prices 2268) pk2268.result = true := by decide +kernel
theorem ok2268 : Done EdenMoment.prices 2268 := ⟨Bundle0283.v4,pk2268,check2268⟩

private noncomputable def pk2269 : Packet EdenMoment.prices 2269 Bundle0283.v5 :=
  witness% EdenMoment.prices 2269 Zone283.valid5 Bundle0283.v5
private theorem check2269 : test 2269 Bundle0283.v5 (EdenMoment.prices 2269) pk2269.result = true := by decide +kernel
theorem ok2269 : Done EdenMoment.prices 2269 := ⟨Bundle0283.v5,pk2269,check2269⟩

private noncomputable def pk2270 : Packet EdenMoment.prices 2270 Bundle0283.v6 :=
  witness% EdenMoment.prices 2270 Zone283.valid6 Bundle0283.v6
private theorem check2270 : test 2270 Bundle0283.v6 (EdenMoment.prices 2270) pk2270.result = true := by decide +kernel
theorem ok2270 : Done EdenMoment.prices 2270 := ⟨Bundle0283.v6,pk2270,check2270⟩

private noncomputable def pk2271 : Packet EdenMoment.prices 2271 Bundle0283.v7 :=
  witness% EdenMoment.prices 2271 Zone283.valid7 Bundle0283.v7
private theorem check2271 : test 2271 Bundle0283.v7 (EdenMoment.prices 2271) pk2271.result = true := by decide +kernel
theorem ok2271 : Done EdenMoment.prices 2271 := ⟨Bundle0283.v7,pk2271,check2271⟩
theorem ready : Complete prices 2268 2272 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2268) (EdenMoment.single ok2269)) (EdenMoment.merge (EdenMoment.single ok2270) (EdenMoment.single ok2271)))
end TiltSeg0567
#print axioms TiltSeg0567.ready
