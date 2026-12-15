import TiltDB
import TiltImport
import Zone0491
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0982

private noncomputable def pk3928 : Packet EdenMoment.prices 3928 Bundle0491.v0 :=
  witness% EdenMoment.prices 3928 Zone491.valid0 Bundle0491.v0
private theorem check3928 : test 3928 Bundle0491.v0 (EdenMoment.prices 3928) pk3928.result = true := by decide +kernel
theorem ok3928 : Done EdenMoment.prices 3928 := ⟨Bundle0491.v0,pk3928,check3928⟩

private noncomputable def pk3929 : Packet EdenMoment.prices 3929 Bundle0491.v1 :=
  witness% EdenMoment.prices 3929 Zone491.valid1 Bundle0491.v1
private theorem check3929 : test 3929 Bundle0491.v1 (EdenMoment.prices 3929) pk3929.result = true := by decide +kernel
theorem ok3929 : Done EdenMoment.prices 3929 := ⟨Bundle0491.v1,pk3929,check3929⟩

private noncomputable def pk3930 : Packet EdenMoment.prices 3930 Bundle0491.v2 :=
  witness% EdenMoment.prices 3930 Zone491.valid2 Bundle0491.v2
private theorem check3930 : test 3930 Bundle0491.v2 (EdenMoment.prices 3930) pk3930.result = true := by decide +kernel
theorem ok3930 : Done EdenMoment.prices 3930 := ⟨Bundle0491.v2,pk3930,check3930⟩

private noncomputable def pk3931 : Packet EdenMoment.prices 3931 Bundle0491.v3 :=
  witness% EdenMoment.prices 3931 Zone491.valid3 Bundle0491.v3
private theorem check3931 : test 3931 Bundle0491.v3 (EdenMoment.prices 3931) pk3931.result = true := by decide +kernel
theorem ok3931 : Done EdenMoment.prices 3931 := ⟨Bundle0491.v3,pk3931,check3931⟩
theorem ready : Complete prices 3928 3932 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3928) (EdenMoment.single ok3929)) (EdenMoment.merge (EdenMoment.single ok3930) (EdenMoment.single ok3931)))
end TiltSeg0982
#print axioms TiltSeg0982.ready
