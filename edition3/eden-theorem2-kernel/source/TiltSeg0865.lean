import TiltDB
import TiltImport
import Zone0432
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0865

private noncomputable def pk3460 : Packet EdenMoment.prices 3460 Bundle0432.v4 :=
  witness% EdenMoment.prices 3460 Zone432.valid4 Bundle0432.v4
private theorem check3460 : test 3460 Bundle0432.v4 (EdenMoment.prices 3460) pk3460.result = true := by decide +kernel
theorem ok3460 : Done EdenMoment.prices 3460 := ⟨Bundle0432.v4,pk3460,check3460⟩

private noncomputable def pk3461 : Packet EdenMoment.prices 3461 Bundle0432.v5 :=
  witness% EdenMoment.prices 3461 Zone432.valid5 Bundle0432.v5
private theorem check3461 : test 3461 Bundle0432.v5 (EdenMoment.prices 3461) pk3461.result = true := by decide +kernel
theorem ok3461 : Done EdenMoment.prices 3461 := ⟨Bundle0432.v5,pk3461,check3461⟩

private noncomputable def pk3462 : Packet EdenMoment.prices 3462 Bundle0432.v6 :=
  witness% EdenMoment.prices 3462 Zone432.valid6 Bundle0432.v6
private theorem check3462 : test 3462 Bundle0432.v6 (EdenMoment.prices 3462) pk3462.result = true := by decide +kernel
theorem ok3462 : Done EdenMoment.prices 3462 := ⟨Bundle0432.v6,pk3462,check3462⟩

private noncomputable def pk3463 : Packet EdenMoment.prices 3463 Bundle0432.v7 :=
  witness% EdenMoment.prices 3463 Zone432.valid7 Bundle0432.v7
private theorem check3463 : test 3463 Bundle0432.v7 (EdenMoment.prices 3463) pk3463.result = true := by decide +kernel
theorem ok3463 : Done EdenMoment.prices 3463 := ⟨Bundle0432.v7,pk3463,check3463⟩
theorem ready : Complete prices 3460 3464 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3460) (EdenMoment.single ok3461)) (EdenMoment.merge (EdenMoment.single ok3462) (EdenMoment.single ok3463)))
end TiltSeg0865
#print axioms TiltSeg0865.ready
