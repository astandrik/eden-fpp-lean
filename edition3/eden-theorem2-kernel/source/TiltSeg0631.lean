import TiltDB
import TiltImport
import Zone0315
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0631

private noncomputable def pk2524 : Packet EdenMoment.prices 2524 Bundle0315.v4 :=
  witness% EdenMoment.prices 2524 Zone315.valid4 Bundle0315.v4
private theorem check2524 : test 2524 Bundle0315.v4 (EdenMoment.prices 2524) pk2524.result = true := by decide +kernel
theorem ok2524 : Done EdenMoment.prices 2524 := ⟨Bundle0315.v4,pk2524,check2524⟩

private noncomputable def pk2525 : Packet EdenMoment.prices 2525 Bundle0315.v5 :=
  witness% EdenMoment.prices 2525 Zone315.valid5 Bundle0315.v5
private theorem check2525 : test 2525 Bundle0315.v5 (EdenMoment.prices 2525) pk2525.result = true := by decide +kernel
theorem ok2525 : Done EdenMoment.prices 2525 := ⟨Bundle0315.v5,pk2525,check2525⟩

private noncomputable def pk2526 : Packet EdenMoment.prices 2526 Bundle0315.v6 :=
  witness% EdenMoment.prices 2526 Zone315.valid6 Bundle0315.v6
private theorem check2526 : test 2526 Bundle0315.v6 (EdenMoment.prices 2526) pk2526.result = true := by decide +kernel
theorem ok2526 : Done EdenMoment.prices 2526 := ⟨Bundle0315.v6,pk2526,check2526⟩

private noncomputable def pk2527 : Packet EdenMoment.prices 2527 Bundle0315.v7 :=
  witness% EdenMoment.prices 2527 Zone315.valid7 Bundle0315.v7
private theorem check2527 : test 2527 Bundle0315.v7 (EdenMoment.prices 2527) pk2527.result = true := by decide +kernel
theorem ok2527 : Done EdenMoment.prices 2527 := ⟨Bundle0315.v7,pk2527,check2527⟩
theorem ready : Complete prices 2524 2528 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2524) (EdenMoment.single ok2525)) (EdenMoment.merge (EdenMoment.single ok2526) (EdenMoment.single ok2527)))
end TiltSeg0631
#print axioms TiltSeg0631.ready
