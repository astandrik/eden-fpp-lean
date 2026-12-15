import TiltDB
import TiltImport
import Zone0448
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0896

private noncomputable def pk3584 : Packet EdenMoment.prices 3584 Bundle0448.v0 :=
  witness% EdenMoment.prices 3584 Zone448.valid0 Bundle0448.v0
private theorem check3584 : test 3584 Bundle0448.v0 (EdenMoment.prices 3584) pk3584.result = true := by decide +kernel
theorem ok3584 : Done EdenMoment.prices 3584 := ⟨Bundle0448.v0,pk3584,check3584⟩

private noncomputable def pk3585 : Packet EdenMoment.prices 3585 Bundle0448.v1 :=
  witness% EdenMoment.prices 3585 Zone448.valid1 Bundle0448.v1
private theorem check3585 : test 3585 Bundle0448.v1 (EdenMoment.prices 3585) pk3585.result = true := by decide +kernel
theorem ok3585 : Done EdenMoment.prices 3585 := ⟨Bundle0448.v1,pk3585,check3585⟩

private noncomputable def pk3586 : Packet EdenMoment.prices 3586 Bundle0448.v2 :=
  witness% EdenMoment.prices 3586 Zone448.valid2 Bundle0448.v2
private theorem check3586 : test 3586 Bundle0448.v2 (EdenMoment.prices 3586) pk3586.result = true := by decide +kernel
theorem ok3586 : Done EdenMoment.prices 3586 := ⟨Bundle0448.v2,pk3586,check3586⟩

private noncomputable def pk3587 : Packet EdenMoment.prices 3587 Bundle0448.v3 :=
  witness% EdenMoment.prices 3587 Zone448.valid3 Bundle0448.v3
private theorem check3587 : test 3587 Bundle0448.v3 (EdenMoment.prices 3587) pk3587.result = true := by decide +kernel
theorem ok3587 : Done EdenMoment.prices 3587 := ⟨Bundle0448.v3,pk3587,check3587⟩
theorem ready : Complete prices 3584 3588 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3584) (EdenMoment.single ok3585)) (EdenMoment.merge (EdenMoment.single ok3586) (EdenMoment.single ok3587)))
end TiltSeg0896
#print axioms TiltSeg0896.ready
