import TiltDB
import TiltImport
import Zone0428
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0856

private noncomputable def pk3424 : Packet EdenMoment.prices 3424 Bundle0428.v0 :=
  witness% EdenMoment.prices 3424 Zone428.valid0 Bundle0428.v0
private theorem check3424 : test 3424 Bundle0428.v0 (EdenMoment.prices 3424) pk3424.result = true := by decide +kernel
theorem ok3424 : Done EdenMoment.prices 3424 := ⟨Bundle0428.v0,pk3424,check3424⟩

private noncomputable def pk3425 : Packet EdenMoment.prices 3425 Bundle0428.v1 :=
  witness% EdenMoment.prices 3425 Zone428.valid1 Bundle0428.v1
private theorem check3425 : test 3425 Bundle0428.v1 (EdenMoment.prices 3425) pk3425.result = true := by decide +kernel
theorem ok3425 : Done EdenMoment.prices 3425 := ⟨Bundle0428.v1,pk3425,check3425⟩

private noncomputable def pk3426 : Packet EdenMoment.prices 3426 Bundle0428.v2 :=
  witness% EdenMoment.prices 3426 Zone428.valid2 Bundle0428.v2
private theorem check3426 : test 3426 Bundle0428.v2 (EdenMoment.prices 3426) pk3426.result = true := by decide +kernel
theorem ok3426 : Done EdenMoment.prices 3426 := ⟨Bundle0428.v2,pk3426,check3426⟩

private noncomputable def pk3427 : Packet EdenMoment.prices 3427 Bundle0428.v3 :=
  witness% EdenMoment.prices 3427 Zone428.valid3 Bundle0428.v3
private theorem check3427 : test 3427 Bundle0428.v3 (EdenMoment.prices 3427) pk3427.result = true := by decide +kernel
theorem ok3427 : Done EdenMoment.prices 3427 := ⟨Bundle0428.v3,pk3427,check3427⟩
theorem ready : Complete prices 3424 3428 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3424) (EdenMoment.single ok3425)) (EdenMoment.merge (EdenMoment.single ok3426) (EdenMoment.single ok3427)))
end TiltSeg0856
#print axioms TiltSeg0856.ready
