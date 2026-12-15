import TiltDB
import TiltImport
import Zone0294
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0589

private noncomputable def pk2356 : Packet EdenMoment.prices 2356 Bundle0294.v4 :=
  witness% EdenMoment.prices 2356 Zone294.valid4 Bundle0294.v4
private theorem check2356 : test 2356 Bundle0294.v4 (EdenMoment.prices 2356) pk2356.result = true := by decide +kernel
theorem ok2356 : Done EdenMoment.prices 2356 := ⟨Bundle0294.v4,pk2356,check2356⟩

private noncomputable def pk2357 : Packet EdenMoment.prices 2357 Bundle0294.v5 :=
  witness% EdenMoment.prices 2357 Zone294.valid5 Bundle0294.v5
private theorem check2357 : test 2357 Bundle0294.v5 (EdenMoment.prices 2357) pk2357.result = true := by decide +kernel
theorem ok2357 : Done EdenMoment.prices 2357 := ⟨Bundle0294.v5,pk2357,check2357⟩

private noncomputable def pk2358 : Packet EdenMoment.prices 2358 Bundle0294.v6 :=
  witness% EdenMoment.prices 2358 Zone294.valid6 Bundle0294.v6
private theorem check2358 : test 2358 Bundle0294.v6 (EdenMoment.prices 2358) pk2358.result = true := by decide +kernel
theorem ok2358 : Done EdenMoment.prices 2358 := ⟨Bundle0294.v6,pk2358,check2358⟩

private noncomputable def pk2359 : Packet EdenMoment.prices 2359 Bundle0294.v7 :=
  witness% EdenMoment.prices 2359 Zone294.valid7 Bundle0294.v7
private theorem check2359 : test 2359 Bundle0294.v7 (EdenMoment.prices 2359) pk2359.result = true := by decide +kernel
theorem ok2359 : Done EdenMoment.prices 2359 := ⟨Bundle0294.v7,pk2359,check2359⟩
theorem ready : Complete prices 2356 2360 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2356) (EdenMoment.single ok2357)) (EdenMoment.merge (EdenMoment.single ok2358) (EdenMoment.single ok2359)))
end TiltSeg0589
#print axioms TiltSeg0589.ready
