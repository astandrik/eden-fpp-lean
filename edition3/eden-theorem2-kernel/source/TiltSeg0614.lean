import TiltDB
import TiltImport
import Zone0307
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0614

private noncomputable def pk2456 : Packet EdenMoment.prices 2456 Bundle0307.v0 :=
  witness% EdenMoment.prices 2456 Zone307.valid0 Bundle0307.v0
private theorem check2456 : test 2456 Bundle0307.v0 (EdenMoment.prices 2456) pk2456.result = true := by decide +kernel
theorem ok2456 : Done EdenMoment.prices 2456 := ⟨Bundle0307.v0,pk2456,check2456⟩

private noncomputable def pk2457 : Packet EdenMoment.prices 2457 Bundle0307.v1 :=
  witness% EdenMoment.prices 2457 Zone307.valid1 Bundle0307.v1
private theorem check2457 : test 2457 Bundle0307.v1 (EdenMoment.prices 2457) pk2457.result = true := by decide +kernel
theorem ok2457 : Done EdenMoment.prices 2457 := ⟨Bundle0307.v1,pk2457,check2457⟩

private noncomputable def pk2458 : Packet EdenMoment.prices 2458 Bundle0307.v2 :=
  witness% EdenMoment.prices 2458 Zone307.valid2 Bundle0307.v2
private theorem check2458 : test 2458 Bundle0307.v2 (EdenMoment.prices 2458) pk2458.result = true := by decide +kernel
theorem ok2458 : Done EdenMoment.prices 2458 := ⟨Bundle0307.v2,pk2458,check2458⟩

private noncomputable def pk2459 : Packet EdenMoment.prices 2459 Bundle0307.v3 :=
  witness% EdenMoment.prices 2459 Zone307.valid3 Bundle0307.v3
private theorem check2459 : test 2459 Bundle0307.v3 (EdenMoment.prices 2459) pk2459.result = true := by decide +kernel
theorem ok2459 : Done EdenMoment.prices 2459 := ⟨Bundle0307.v3,pk2459,check2459⟩
theorem ready : Complete prices 2456 2460 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2456) (EdenMoment.single ok2457)) (EdenMoment.merge (EdenMoment.single ok2458) (EdenMoment.single ok2459)))
end TiltSeg0614
#print axioms TiltSeg0614.ready
