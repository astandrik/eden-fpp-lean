import TiltDB
import TiltImport
import Zone0440
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0881

private noncomputable def pk3524 : Packet EdenMoment.prices 3524 Bundle0440.v4 :=
  witness% EdenMoment.prices 3524 Zone440.valid4 Bundle0440.v4
private theorem check3524 : test 3524 Bundle0440.v4 (EdenMoment.prices 3524) pk3524.result = true := by decide +kernel
theorem ok3524 : Done EdenMoment.prices 3524 := ⟨Bundle0440.v4,pk3524,check3524⟩

private noncomputable def pk3525 : Packet EdenMoment.prices 3525 Bundle0440.v5 :=
  witness% EdenMoment.prices 3525 Zone440.valid5 Bundle0440.v5
private theorem check3525 : test 3525 Bundle0440.v5 (EdenMoment.prices 3525) pk3525.result = true := by decide +kernel
theorem ok3525 : Done EdenMoment.prices 3525 := ⟨Bundle0440.v5,pk3525,check3525⟩

private noncomputable def pk3526 : Packet EdenMoment.prices 3526 Bundle0440.v6 :=
  witness% EdenMoment.prices 3526 Zone440.valid6 Bundle0440.v6
private theorem check3526 : test 3526 Bundle0440.v6 (EdenMoment.prices 3526) pk3526.result = true := by decide +kernel
theorem ok3526 : Done EdenMoment.prices 3526 := ⟨Bundle0440.v6,pk3526,check3526⟩

private noncomputable def pk3527 : Packet EdenMoment.prices 3527 Bundle0440.v7 :=
  witness% EdenMoment.prices 3527 Zone440.valid7 Bundle0440.v7
private theorem check3527 : test 3527 Bundle0440.v7 (EdenMoment.prices 3527) pk3527.result = true := by decide +kernel
theorem ok3527 : Done EdenMoment.prices 3527 := ⟨Bundle0440.v7,pk3527,check3527⟩
theorem ready : Complete prices 3524 3528 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3524) (EdenMoment.single ok3525)) (EdenMoment.merge (EdenMoment.single ok3526) (EdenMoment.single ok3527)))
end TiltSeg0881
#print axioms TiltSeg0881.ready
