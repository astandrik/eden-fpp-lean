import TiltDB
import TiltImport
import Zone0285
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0570

private noncomputable def pk2280 : Packet EdenMoment.prices 2280 Bundle0285.v0 :=
  witness% EdenMoment.prices 2280 Zone285.valid0 Bundle0285.v0
private theorem check2280 : test 2280 Bundle0285.v0 (EdenMoment.prices 2280) pk2280.result = true := by decide +kernel
theorem ok2280 : Done EdenMoment.prices 2280 := ⟨Bundle0285.v0,pk2280,check2280⟩

private noncomputable def pk2281 : Packet EdenMoment.prices 2281 Bundle0285.v1 :=
  witness% EdenMoment.prices 2281 Zone285.valid1 Bundle0285.v1
private theorem check2281 : test 2281 Bundle0285.v1 (EdenMoment.prices 2281) pk2281.result = true := by decide +kernel
theorem ok2281 : Done EdenMoment.prices 2281 := ⟨Bundle0285.v1,pk2281,check2281⟩

private noncomputable def pk2282 : Packet EdenMoment.prices 2282 Bundle0285.v2 :=
  witness% EdenMoment.prices 2282 Zone285.valid2 Bundle0285.v2
private theorem check2282 : test 2282 Bundle0285.v2 (EdenMoment.prices 2282) pk2282.result = true := by decide +kernel
theorem ok2282 : Done EdenMoment.prices 2282 := ⟨Bundle0285.v2,pk2282,check2282⟩

private noncomputable def pk2283 : Packet EdenMoment.prices 2283 Bundle0285.v3 :=
  witness% EdenMoment.prices 2283 Zone285.valid3 Bundle0285.v3
private theorem check2283 : test 2283 Bundle0285.v3 (EdenMoment.prices 2283) pk2283.result = true := by decide +kernel
theorem ok2283 : Done EdenMoment.prices 2283 := ⟨Bundle0285.v3,pk2283,check2283⟩
theorem ready : Complete prices 2280 2284 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2280) (EdenMoment.single ok2281)) (EdenMoment.merge (EdenMoment.single ok2282) (EdenMoment.single ok2283)))
end TiltSeg0570
#print axioms TiltSeg0570.ready
