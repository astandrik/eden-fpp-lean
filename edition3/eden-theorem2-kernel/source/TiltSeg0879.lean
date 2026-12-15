import TiltDB
import TiltImport
import Zone0439
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0879

private noncomputable def pk3516 : Packet EdenMoment.prices 3516 Bundle0439.v4 :=
  witness% EdenMoment.prices 3516 Zone439.valid4 Bundle0439.v4
private theorem check3516 : test 3516 Bundle0439.v4 (EdenMoment.prices 3516) pk3516.result = true := by decide +kernel
theorem ok3516 : Done EdenMoment.prices 3516 := ⟨Bundle0439.v4,pk3516,check3516⟩

private noncomputable def pk3517 : Packet EdenMoment.prices 3517 Bundle0439.v5 :=
  witness% EdenMoment.prices 3517 Zone439.valid5 Bundle0439.v5
private theorem check3517 : test 3517 Bundle0439.v5 (EdenMoment.prices 3517) pk3517.result = true := by decide +kernel
theorem ok3517 : Done EdenMoment.prices 3517 := ⟨Bundle0439.v5,pk3517,check3517⟩

private noncomputable def pk3518 : Packet EdenMoment.prices 3518 Bundle0439.v6 :=
  witness% EdenMoment.prices 3518 Zone439.valid6 Bundle0439.v6
private theorem check3518 : test 3518 Bundle0439.v6 (EdenMoment.prices 3518) pk3518.result = true := by decide +kernel
theorem ok3518 : Done EdenMoment.prices 3518 := ⟨Bundle0439.v6,pk3518,check3518⟩

private noncomputable def pk3519 : Packet EdenMoment.prices 3519 Bundle0439.v7 :=
  witness% EdenMoment.prices 3519 Zone439.valid7 Bundle0439.v7
private theorem check3519 : test 3519 Bundle0439.v7 (EdenMoment.prices 3519) pk3519.result = true := by decide +kernel
theorem ok3519 : Done EdenMoment.prices 3519 := ⟨Bundle0439.v7,pk3519,check3519⟩
theorem ready : Complete prices 3516 3520 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3516) (EdenMoment.single ok3517)) (EdenMoment.merge (EdenMoment.single ok3518) (EdenMoment.single ok3519)))
end TiltSeg0879
#print axioms TiltSeg0879.ready
