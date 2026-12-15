import TiltDB
import TiltImport
import Zone0471
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0943

private noncomputable def pk3772 : Packet EdenMoment.prices 3772 Bundle0471.v4 :=
  witness% EdenMoment.prices 3772 Zone471.valid4 Bundle0471.v4
private theorem check3772 : test 3772 Bundle0471.v4 (EdenMoment.prices 3772) pk3772.result = true := by decide +kernel
theorem ok3772 : Done EdenMoment.prices 3772 := ⟨Bundle0471.v4,pk3772,check3772⟩

private noncomputable def pk3773 : Packet EdenMoment.prices 3773 Bundle0471.v5 :=
  witness% EdenMoment.prices 3773 Zone471.valid5 Bundle0471.v5
private theorem check3773 : test 3773 Bundle0471.v5 (EdenMoment.prices 3773) pk3773.result = true := by decide +kernel
theorem ok3773 : Done EdenMoment.prices 3773 := ⟨Bundle0471.v5,pk3773,check3773⟩

private noncomputable def pk3774 : Packet EdenMoment.prices 3774 Bundle0471.v6 :=
  witness% EdenMoment.prices 3774 Zone471.valid6 Bundle0471.v6
private theorem check3774 : test 3774 Bundle0471.v6 (EdenMoment.prices 3774) pk3774.result = true := by decide +kernel
theorem ok3774 : Done EdenMoment.prices 3774 := ⟨Bundle0471.v6,pk3774,check3774⟩

private noncomputable def pk3775 : Packet EdenMoment.prices 3775 Bundle0471.v7 :=
  witness% EdenMoment.prices 3775 Zone471.valid7 Bundle0471.v7
private theorem check3775 : test 3775 Bundle0471.v7 (EdenMoment.prices 3775) pk3775.result = true := by decide +kernel
theorem ok3775 : Done EdenMoment.prices 3775 := ⟨Bundle0471.v7,pk3775,check3775⟩
theorem ready : Complete prices 3772 3776 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3772) (EdenMoment.single ok3773)) (EdenMoment.merge (EdenMoment.single ok3774) (EdenMoment.single ok3775)))
end TiltSeg0943
#print axioms TiltSeg0943.ready
