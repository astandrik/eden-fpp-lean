import TiltDB
import TiltImport
import Zone0562
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1125

private noncomputable def pk4500 : Packet EdenMoment.prices 4500 Bundle0562.v4 :=
  witness% EdenMoment.prices 4500 Zone562.valid4 Bundle0562.v4
private theorem check4500 : test 4500 Bundle0562.v4 (EdenMoment.prices 4500) pk4500.result = true := by decide +kernel
theorem ok4500 : Done EdenMoment.prices 4500 := ⟨Bundle0562.v4,pk4500,check4500⟩

private noncomputable def pk4501 : Packet EdenMoment.prices 4501 Bundle0562.v5 :=
  witness% EdenMoment.prices 4501 Zone562.valid5 Bundle0562.v5
private theorem check4501 : test 4501 Bundle0562.v5 (EdenMoment.prices 4501) pk4501.result = true := by decide +kernel
theorem ok4501 : Done EdenMoment.prices 4501 := ⟨Bundle0562.v5,pk4501,check4501⟩

private noncomputable def pk4502 : Packet EdenMoment.prices 4502 Bundle0562.v6 :=
  witness% EdenMoment.prices 4502 Zone562.valid6 Bundle0562.v6
private theorem check4502 : test 4502 Bundle0562.v6 (EdenMoment.prices 4502) pk4502.result = true := by decide +kernel
theorem ok4502 : Done EdenMoment.prices 4502 := ⟨Bundle0562.v6,pk4502,check4502⟩

private noncomputable def pk4503 : Packet EdenMoment.prices 4503 Bundle0562.v7 :=
  witness% EdenMoment.prices 4503 Zone562.valid7 Bundle0562.v7
private theorem check4503 : test 4503 Bundle0562.v7 (EdenMoment.prices 4503) pk4503.result = true := by decide +kernel
theorem ok4503 : Done EdenMoment.prices 4503 := ⟨Bundle0562.v7,pk4503,check4503⟩
theorem ready : Complete prices 4500 4504 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4500) (EdenMoment.single ok4501)) (EdenMoment.merge (EdenMoment.single ok4502) (EdenMoment.single ok4503)))
end TiltSeg1125
#print axioms TiltSeg1125.ready
