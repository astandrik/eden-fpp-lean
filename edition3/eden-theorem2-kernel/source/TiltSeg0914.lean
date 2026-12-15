import TiltDB
import TiltImport
import Zone0457
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0914

private noncomputable def pk3656 : Packet EdenMoment.prices 3656 Bundle0457.v0 :=
  witness% EdenMoment.prices 3656 Zone457.valid0 Bundle0457.v0
private theorem check3656 : test 3656 Bundle0457.v0 (EdenMoment.prices 3656) pk3656.result = true := by decide +kernel
theorem ok3656 : Done EdenMoment.prices 3656 := ⟨Bundle0457.v0,pk3656,check3656⟩

private noncomputable def pk3657 : Packet EdenMoment.prices 3657 Bundle0457.v1 :=
  witness% EdenMoment.prices 3657 Zone457.valid1 Bundle0457.v1
private theorem check3657 : test 3657 Bundle0457.v1 (EdenMoment.prices 3657) pk3657.result = true := by decide +kernel
theorem ok3657 : Done EdenMoment.prices 3657 := ⟨Bundle0457.v1,pk3657,check3657⟩

private noncomputable def pk3658 : Packet EdenMoment.prices 3658 Bundle0457.v2 :=
  witness% EdenMoment.prices 3658 Zone457.valid2 Bundle0457.v2
private theorem check3658 : test 3658 Bundle0457.v2 (EdenMoment.prices 3658) pk3658.result = true := by decide +kernel
theorem ok3658 : Done EdenMoment.prices 3658 := ⟨Bundle0457.v2,pk3658,check3658⟩

private noncomputable def pk3659 : Packet EdenMoment.prices 3659 Bundle0457.v3 :=
  witness% EdenMoment.prices 3659 Zone457.valid3 Bundle0457.v3
private theorem check3659 : test 3659 Bundle0457.v3 (EdenMoment.prices 3659) pk3659.result = true := by decide +kernel
theorem ok3659 : Done EdenMoment.prices 3659 := ⟨Bundle0457.v3,pk3659,check3659⟩
theorem ready : Complete prices 3656 3660 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3656) (EdenMoment.single ok3657)) (EdenMoment.merge (EdenMoment.single ok3658) (EdenMoment.single ok3659)))
end TiltSeg0914
#print axioms TiltSeg0914.ready
