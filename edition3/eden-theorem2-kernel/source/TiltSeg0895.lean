import TiltDB
import TiltImport
import Zone0447
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0895

private noncomputable def pk3580 : Packet EdenMoment.prices 3580 Bundle0447.v4 :=
  witness% EdenMoment.prices 3580 Zone447.valid4 Bundle0447.v4
private theorem check3580 : test 3580 Bundle0447.v4 (EdenMoment.prices 3580) pk3580.result = true := by decide +kernel
theorem ok3580 : Done EdenMoment.prices 3580 := ⟨Bundle0447.v4,pk3580,check3580⟩

private noncomputable def pk3581 : Packet EdenMoment.prices 3581 Bundle0447.v5 :=
  witness% EdenMoment.prices 3581 Zone447.valid5 Bundle0447.v5
private theorem check3581 : test 3581 Bundle0447.v5 (EdenMoment.prices 3581) pk3581.result = true := by decide +kernel
theorem ok3581 : Done EdenMoment.prices 3581 := ⟨Bundle0447.v5,pk3581,check3581⟩

private noncomputable def pk3582 : Packet EdenMoment.prices 3582 Bundle0447.v6 :=
  witness% EdenMoment.prices 3582 Zone447.valid6 Bundle0447.v6
private theorem check3582 : test 3582 Bundle0447.v6 (EdenMoment.prices 3582) pk3582.result = true := by decide +kernel
theorem ok3582 : Done EdenMoment.prices 3582 := ⟨Bundle0447.v6,pk3582,check3582⟩

private noncomputable def pk3583 : Packet EdenMoment.prices 3583 Bundle0447.v7 :=
  witness% EdenMoment.prices 3583 Zone447.valid7 Bundle0447.v7
private theorem check3583 : test 3583 Bundle0447.v7 (EdenMoment.prices 3583) pk3583.result = true := by decide +kernel
theorem ok3583 : Done EdenMoment.prices 3583 := ⟨Bundle0447.v7,pk3583,check3583⟩
theorem ready : Complete prices 3580 3584 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3580) (EdenMoment.single ok3581)) (EdenMoment.merge (EdenMoment.single ok3582) (EdenMoment.single ok3583)))
end TiltSeg0895
#print axioms TiltSeg0895.ready
