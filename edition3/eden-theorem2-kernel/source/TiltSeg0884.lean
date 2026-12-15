import TiltDB
import TiltImport
import Zone0442
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0884

private noncomputable def pk3536 : Packet EdenMoment.prices 3536 Bundle0442.v0 :=
  witness% EdenMoment.prices 3536 Zone442.valid0 Bundle0442.v0
private theorem check3536 : test 3536 Bundle0442.v0 (EdenMoment.prices 3536) pk3536.result = true := by decide +kernel
theorem ok3536 : Done EdenMoment.prices 3536 := ⟨Bundle0442.v0,pk3536,check3536⟩

private noncomputable def pk3537 : Packet EdenMoment.prices 3537 Bundle0442.v1 :=
  witness% EdenMoment.prices 3537 Zone442.valid1 Bundle0442.v1
private theorem check3537 : test 3537 Bundle0442.v1 (EdenMoment.prices 3537) pk3537.result = true := by decide +kernel
theorem ok3537 : Done EdenMoment.prices 3537 := ⟨Bundle0442.v1,pk3537,check3537⟩

private noncomputable def pk3538 : Packet EdenMoment.prices 3538 Bundle0442.v2 :=
  witness% EdenMoment.prices 3538 Zone442.valid2 Bundle0442.v2
private theorem check3538 : test 3538 Bundle0442.v2 (EdenMoment.prices 3538) pk3538.result = true := by decide +kernel
theorem ok3538 : Done EdenMoment.prices 3538 := ⟨Bundle0442.v2,pk3538,check3538⟩

private noncomputable def pk3539 : Packet EdenMoment.prices 3539 Bundle0442.v3 :=
  witness% EdenMoment.prices 3539 Zone442.valid3 Bundle0442.v3
private theorem check3539 : test 3539 Bundle0442.v3 (EdenMoment.prices 3539) pk3539.result = true := by decide +kernel
theorem ok3539 : Done EdenMoment.prices 3539 := ⟨Bundle0442.v3,pk3539,check3539⟩
theorem ready : Complete prices 3536 3540 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3536) (EdenMoment.single ok3537)) (EdenMoment.merge (EdenMoment.single ok3538) (EdenMoment.single ok3539)))
end TiltSeg0884
#print axioms TiltSeg0884.ready
