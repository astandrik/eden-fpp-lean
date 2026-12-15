import TiltDB
import TiltImport
import Zone0535
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1070

private noncomputable def pk4280 : Packet EdenMoment.prices 4280 Bundle0535.v0 :=
  witness% EdenMoment.prices 4280 Zone535.valid0 Bundle0535.v0
private theorem check4280 : test 4280 Bundle0535.v0 (EdenMoment.prices 4280) pk4280.result = true := by decide +kernel
theorem ok4280 : Done EdenMoment.prices 4280 := ⟨Bundle0535.v0,pk4280,check4280⟩

private noncomputable def pk4281 : Packet EdenMoment.prices 4281 Bundle0535.v1 :=
  witness% EdenMoment.prices 4281 Zone535.valid1 Bundle0535.v1
private theorem check4281 : test 4281 Bundle0535.v1 (EdenMoment.prices 4281) pk4281.result = true := by decide +kernel
theorem ok4281 : Done EdenMoment.prices 4281 := ⟨Bundle0535.v1,pk4281,check4281⟩

private noncomputable def pk4282 : Packet EdenMoment.prices 4282 Bundle0535.v2 :=
  witness% EdenMoment.prices 4282 Zone535.valid2 Bundle0535.v2
private theorem check4282 : test 4282 Bundle0535.v2 (EdenMoment.prices 4282) pk4282.result = true := by decide +kernel
theorem ok4282 : Done EdenMoment.prices 4282 := ⟨Bundle0535.v2,pk4282,check4282⟩

private noncomputable def pk4283 : Packet EdenMoment.prices 4283 Bundle0535.v3 :=
  witness% EdenMoment.prices 4283 Zone535.valid3 Bundle0535.v3
private theorem check4283 : test 4283 Bundle0535.v3 (EdenMoment.prices 4283) pk4283.result = true := by decide +kernel
theorem ok4283 : Done EdenMoment.prices 4283 := ⟨Bundle0535.v3,pk4283,check4283⟩
theorem ready : Complete prices 4280 4284 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4280) (EdenMoment.single ok4281)) (EdenMoment.merge (EdenMoment.single ok4282) (EdenMoment.single ok4283)))
end TiltSeg1070
#print axioms TiltSeg1070.ready
