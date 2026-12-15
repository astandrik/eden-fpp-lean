import TiltDB
import TiltImport
import Zone0792
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1584

private noncomputable def pk6336 : Packet EdenMoment.prices 6336 Bundle0792.v0 :=
  witness% EdenMoment.prices 6336 Zone792.valid0 Bundle0792.v0
private theorem check6336 : test 6336 Bundle0792.v0 (EdenMoment.prices 6336) pk6336.result = true := by decide +kernel
theorem ok6336 : Done EdenMoment.prices 6336 := ⟨Bundle0792.v0,pk6336,check6336⟩

private noncomputable def pk6337 : Packet EdenMoment.prices 6337 Bundle0792.v1 :=
  witness% EdenMoment.prices 6337 Zone792.valid1 Bundle0792.v1
private theorem check6337 : test 6337 Bundle0792.v1 (EdenMoment.prices 6337) pk6337.result = true := by decide +kernel
theorem ok6337 : Done EdenMoment.prices 6337 := ⟨Bundle0792.v1,pk6337,check6337⟩

private noncomputable def pk6338 : Packet EdenMoment.prices 6338 Bundle0792.v2 :=
  witness% EdenMoment.prices 6338 Zone792.valid2 Bundle0792.v2
private theorem check6338 : test 6338 Bundle0792.v2 (EdenMoment.prices 6338) pk6338.result = true := by decide +kernel
theorem ok6338 : Done EdenMoment.prices 6338 := ⟨Bundle0792.v2,pk6338,check6338⟩

private noncomputable def pk6339 : Packet EdenMoment.prices 6339 Bundle0792.v3 :=
  witness% EdenMoment.prices 6339 Zone792.valid3 Bundle0792.v3
private theorem check6339 : test 6339 Bundle0792.v3 (EdenMoment.prices 6339) pk6339.result = true := by decide +kernel
theorem ok6339 : Done EdenMoment.prices 6339 := ⟨Bundle0792.v3,pk6339,check6339⟩
theorem ready : Complete prices 6336 6340 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6336) (EdenMoment.single ok6337)) (EdenMoment.merge (EdenMoment.single ok6338) (EdenMoment.single ok6339)))
end TiltSeg1584
#print axioms TiltSeg1584.ready
