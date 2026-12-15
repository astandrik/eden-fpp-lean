import TiltDB
import TiltImport
import Zone0035
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0070

private noncomputable def pk280 : Packet EdenMoment.prices 280 Bundle0035.v0 :=
  witness% EdenMoment.prices 280 Zone35.valid0 Bundle0035.v0
private theorem check280 : test 280 Bundle0035.v0 (EdenMoment.prices 280) pk280.result = true := by decide +kernel
theorem ok280 : Done EdenMoment.prices 280 := ⟨Bundle0035.v0,pk280,check280⟩

private noncomputable def pk281 : Packet EdenMoment.prices 281 Bundle0035.v1 :=
  witness% EdenMoment.prices 281 Zone35.valid1 Bundle0035.v1
private theorem check281 : test 281 Bundle0035.v1 (EdenMoment.prices 281) pk281.result = true := by decide +kernel
theorem ok281 : Done EdenMoment.prices 281 := ⟨Bundle0035.v1,pk281,check281⟩

private noncomputable def pk282 : Packet EdenMoment.prices 282 Bundle0035.v2 :=
  witness% EdenMoment.prices 282 Zone35.valid2 Bundle0035.v2
private theorem check282 : test 282 Bundle0035.v2 (EdenMoment.prices 282) pk282.result = true := by decide +kernel
theorem ok282 : Done EdenMoment.prices 282 := ⟨Bundle0035.v2,pk282,check282⟩

private noncomputable def pk283 : Packet EdenMoment.prices 283 Bundle0035.v3 :=
  witness% EdenMoment.prices 283 Zone35.valid3 Bundle0035.v3
private theorem check283 : test 283 Bundle0035.v3 (EdenMoment.prices 283) pk283.result = true := by decide +kernel
theorem ok283 : Done EdenMoment.prices 283 := ⟨Bundle0035.v3,pk283,check283⟩
theorem ready : Complete prices 280 284 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok280) (EdenMoment.single ok281)) (EdenMoment.merge (EdenMoment.single ok282) (EdenMoment.single ok283)))
end TiltSeg0070
#print axioms TiltSeg0070.ready
