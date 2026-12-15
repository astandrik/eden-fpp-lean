import TiltDB
import TiltImport
import Zone0562
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1124

private noncomputable def pk4496 : Packet EdenMoment.prices 4496 Bundle0562.v0 :=
  witness% EdenMoment.prices 4496 Zone562.valid0 Bundle0562.v0
private theorem check4496 : test 4496 Bundle0562.v0 (EdenMoment.prices 4496) pk4496.result = true := by decide +kernel
theorem ok4496 : Done EdenMoment.prices 4496 := ⟨Bundle0562.v0,pk4496,check4496⟩

private noncomputable def pk4497 : Packet EdenMoment.prices 4497 Bundle0562.v1 :=
  witness% EdenMoment.prices 4497 Zone562.valid1 Bundle0562.v1
private theorem check4497 : test 4497 Bundle0562.v1 (EdenMoment.prices 4497) pk4497.result = true := by decide +kernel
theorem ok4497 : Done EdenMoment.prices 4497 := ⟨Bundle0562.v1,pk4497,check4497⟩

private noncomputable def pk4498 : Packet EdenMoment.prices 4498 Bundle0562.v2 :=
  witness% EdenMoment.prices 4498 Zone562.valid2 Bundle0562.v2
private theorem check4498 : test 4498 Bundle0562.v2 (EdenMoment.prices 4498) pk4498.result = true := by decide +kernel
theorem ok4498 : Done EdenMoment.prices 4498 := ⟨Bundle0562.v2,pk4498,check4498⟩

private noncomputable def pk4499 : Packet EdenMoment.prices 4499 Bundle0562.v3 :=
  witness% EdenMoment.prices 4499 Zone562.valid3 Bundle0562.v3
private theorem check4499 : test 4499 Bundle0562.v3 (EdenMoment.prices 4499) pk4499.result = true := by decide +kernel
theorem ok4499 : Done EdenMoment.prices 4499 := ⟨Bundle0562.v3,pk4499,check4499⟩
theorem ready : Complete prices 4496 4500 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4496) (EdenMoment.single ok4497)) (EdenMoment.merge (EdenMoment.single ok4498) (EdenMoment.single ok4499)))
end TiltSeg1124
#print axioms TiltSeg1124.ready
