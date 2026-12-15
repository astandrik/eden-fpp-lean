import TiltDB
import TiltImport
import Zone0459
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0919

private noncomputable def pk3676 : Packet EdenMoment.prices 3676 Bundle0459.v4 :=
  witness% EdenMoment.prices 3676 Zone459.valid4 Bundle0459.v4
private theorem check3676 : test 3676 Bundle0459.v4 (EdenMoment.prices 3676) pk3676.result = true := by decide +kernel
theorem ok3676 : Done EdenMoment.prices 3676 := ⟨Bundle0459.v4,pk3676,check3676⟩

private noncomputable def pk3677 : Packet EdenMoment.prices 3677 Bundle0459.v5 :=
  witness% EdenMoment.prices 3677 Zone459.valid5 Bundle0459.v5
private theorem check3677 : test 3677 Bundle0459.v5 (EdenMoment.prices 3677) pk3677.result = true := by decide +kernel
theorem ok3677 : Done EdenMoment.prices 3677 := ⟨Bundle0459.v5,pk3677,check3677⟩

private noncomputable def pk3678 : Packet EdenMoment.prices 3678 Bundle0459.v6 :=
  witness% EdenMoment.prices 3678 Zone459.valid6 Bundle0459.v6
private theorem check3678 : test 3678 Bundle0459.v6 (EdenMoment.prices 3678) pk3678.result = true := by decide +kernel
theorem ok3678 : Done EdenMoment.prices 3678 := ⟨Bundle0459.v6,pk3678,check3678⟩

private noncomputable def pk3679 : Packet EdenMoment.prices 3679 Bundle0459.v7 :=
  witness% EdenMoment.prices 3679 Zone459.valid7 Bundle0459.v7
private theorem check3679 : test 3679 Bundle0459.v7 (EdenMoment.prices 3679) pk3679.result = true := by decide +kernel
theorem ok3679 : Done EdenMoment.prices 3679 := ⟨Bundle0459.v7,pk3679,check3679⟩
theorem ready : Complete prices 3676 3680 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3676) (EdenMoment.single ok3677)) (EdenMoment.merge (EdenMoment.single ok3678) (EdenMoment.single ok3679)))
end TiltSeg0919
#print axioms TiltSeg0919.ready
