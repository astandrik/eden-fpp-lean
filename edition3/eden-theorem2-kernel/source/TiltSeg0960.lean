import TiltDB
import TiltImport
import Zone0480
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0960

private noncomputable def pk3840 : Packet EdenMoment.prices 3840 Bundle0480.v0 :=
  witness% EdenMoment.prices 3840 Zone480.valid0 Bundle0480.v0
private theorem check3840 : test 3840 Bundle0480.v0 (EdenMoment.prices 3840) pk3840.result = true := by decide +kernel
theorem ok3840 : Done EdenMoment.prices 3840 := ⟨Bundle0480.v0,pk3840,check3840⟩

private noncomputable def pk3841 : Packet EdenMoment.prices 3841 Bundle0480.v1 :=
  witness% EdenMoment.prices 3841 Zone480.valid1 Bundle0480.v1
private theorem check3841 : test 3841 Bundle0480.v1 (EdenMoment.prices 3841) pk3841.result = true := by decide +kernel
theorem ok3841 : Done EdenMoment.prices 3841 := ⟨Bundle0480.v1,pk3841,check3841⟩

private noncomputable def pk3842 : Packet EdenMoment.prices 3842 Bundle0480.v2 :=
  witness% EdenMoment.prices 3842 Zone480.valid2 Bundle0480.v2
private theorem check3842 : test 3842 Bundle0480.v2 (EdenMoment.prices 3842) pk3842.result = true := by decide +kernel
theorem ok3842 : Done EdenMoment.prices 3842 := ⟨Bundle0480.v2,pk3842,check3842⟩

private noncomputable def pk3843 : Packet EdenMoment.prices 3843 Bundle0480.v3 :=
  witness% EdenMoment.prices 3843 Zone480.valid3 Bundle0480.v3
private theorem check3843 : test 3843 Bundle0480.v3 (EdenMoment.prices 3843) pk3843.result = true := by decide +kernel
theorem ok3843 : Done EdenMoment.prices 3843 := ⟨Bundle0480.v3,pk3843,check3843⟩
theorem ready : Complete prices 3840 3844 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3840) (EdenMoment.single ok3841)) (EdenMoment.merge (EdenMoment.single ok3842) (EdenMoment.single ok3843)))
end TiltSeg0960
#print axioms TiltSeg0960.ready
