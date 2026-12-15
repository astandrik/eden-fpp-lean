import TiltDB
import TiltImport
import Zone0542
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1084

private noncomputable def pk4336 : Packet EdenMoment.prices 4336 Bundle0542.v0 :=
  witness% EdenMoment.prices 4336 Zone542.valid0 Bundle0542.v0
private theorem check4336 : test 4336 Bundle0542.v0 (EdenMoment.prices 4336) pk4336.result = true := by decide +kernel
theorem ok4336 : Done EdenMoment.prices 4336 := ⟨Bundle0542.v0,pk4336,check4336⟩

private noncomputable def pk4337 : Packet EdenMoment.prices 4337 Bundle0542.v1 :=
  witness% EdenMoment.prices 4337 Zone542.valid1 Bundle0542.v1
private theorem check4337 : test 4337 Bundle0542.v1 (EdenMoment.prices 4337) pk4337.result = true := by decide +kernel
theorem ok4337 : Done EdenMoment.prices 4337 := ⟨Bundle0542.v1,pk4337,check4337⟩

private noncomputable def pk4338 : Packet EdenMoment.prices 4338 Bundle0542.v2 :=
  witness% EdenMoment.prices 4338 Zone542.valid2 Bundle0542.v2
private theorem check4338 : test 4338 Bundle0542.v2 (EdenMoment.prices 4338) pk4338.result = true := by decide +kernel
theorem ok4338 : Done EdenMoment.prices 4338 := ⟨Bundle0542.v2,pk4338,check4338⟩

private noncomputable def pk4339 : Packet EdenMoment.prices 4339 Bundle0542.v3 :=
  witness% EdenMoment.prices 4339 Zone542.valid3 Bundle0542.v3
private theorem check4339 : test 4339 Bundle0542.v3 (EdenMoment.prices 4339) pk4339.result = true := by decide +kernel
theorem ok4339 : Done EdenMoment.prices 4339 := ⟨Bundle0542.v3,pk4339,check4339⟩
theorem ready : Complete prices 4336 4340 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4336) (EdenMoment.single ok4337)) (EdenMoment.merge (EdenMoment.single ok4338) (EdenMoment.single ok4339)))
end TiltSeg1084
#print axioms TiltSeg1084.ready
