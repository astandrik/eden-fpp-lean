import TiltDB
import TiltImport
import Zone0445
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0890

private noncomputable def pk3560 : Packet EdenMoment.prices 3560 Bundle0445.v0 :=
  witness% EdenMoment.prices 3560 Zone445.valid0 Bundle0445.v0
private theorem check3560 : test 3560 Bundle0445.v0 (EdenMoment.prices 3560) pk3560.result = true := by decide +kernel
theorem ok3560 : Done EdenMoment.prices 3560 := ⟨Bundle0445.v0,pk3560,check3560⟩

private noncomputable def pk3561 : Packet EdenMoment.prices 3561 Bundle0445.v1 :=
  witness% EdenMoment.prices 3561 Zone445.valid1 Bundle0445.v1
private theorem check3561 : test 3561 Bundle0445.v1 (EdenMoment.prices 3561) pk3561.result = true := by decide +kernel
theorem ok3561 : Done EdenMoment.prices 3561 := ⟨Bundle0445.v1,pk3561,check3561⟩

private noncomputable def pk3562 : Packet EdenMoment.prices 3562 Bundle0445.v2 :=
  witness% EdenMoment.prices 3562 Zone445.valid2 Bundle0445.v2
private theorem check3562 : test 3562 Bundle0445.v2 (EdenMoment.prices 3562) pk3562.result = true := by decide +kernel
theorem ok3562 : Done EdenMoment.prices 3562 := ⟨Bundle0445.v2,pk3562,check3562⟩

private noncomputable def pk3563 : Packet EdenMoment.prices 3563 Bundle0445.v3 :=
  witness% EdenMoment.prices 3563 Zone445.valid3 Bundle0445.v3
private theorem check3563 : test 3563 Bundle0445.v3 (EdenMoment.prices 3563) pk3563.result = true := by decide +kernel
theorem ok3563 : Done EdenMoment.prices 3563 := ⟨Bundle0445.v3,pk3563,check3563⟩
theorem ready : Complete prices 3560 3564 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3560) (EdenMoment.single ok3561)) (EdenMoment.merge (EdenMoment.single ok3562) (EdenMoment.single ok3563)))
end TiltSeg0890
#print axioms TiltSeg0890.ready
