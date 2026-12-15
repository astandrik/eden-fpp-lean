import TiltDB
import TiltImport
import Zone0421
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0842

private noncomputable def pk3368 : Packet EdenMoment.prices 3368 Bundle0421.v0 :=
  witness% EdenMoment.prices 3368 Zone421.valid0 Bundle0421.v0
private theorem check3368 : test 3368 Bundle0421.v0 (EdenMoment.prices 3368) pk3368.result = true := by decide +kernel
theorem ok3368 : Done EdenMoment.prices 3368 := ⟨Bundle0421.v0,pk3368,check3368⟩

private noncomputable def pk3369 : Packet EdenMoment.prices 3369 Bundle0421.v1 :=
  witness% EdenMoment.prices 3369 Zone421.valid1 Bundle0421.v1
private theorem check3369 : test 3369 Bundle0421.v1 (EdenMoment.prices 3369) pk3369.result = true := by decide +kernel
theorem ok3369 : Done EdenMoment.prices 3369 := ⟨Bundle0421.v1,pk3369,check3369⟩

private noncomputable def pk3370 : Packet EdenMoment.prices 3370 Bundle0421.v2 :=
  witness% EdenMoment.prices 3370 Zone421.valid2 Bundle0421.v2
private theorem check3370 : test 3370 Bundle0421.v2 (EdenMoment.prices 3370) pk3370.result = true := by decide +kernel
theorem ok3370 : Done EdenMoment.prices 3370 := ⟨Bundle0421.v2,pk3370,check3370⟩

private noncomputable def pk3371 : Packet EdenMoment.prices 3371 Bundle0421.v3 :=
  witness% EdenMoment.prices 3371 Zone421.valid3 Bundle0421.v3
private theorem check3371 : test 3371 Bundle0421.v3 (EdenMoment.prices 3371) pk3371.result = true := by decide +kernel
theorem ok3371 : Done EdenMoment.prices 3371 := ⟨Bundle0421.v3,pk3371,check3371⟩
theorem ready : Complete prices 3368 3372 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3368) (EdenMoment.single ok3369)) (EdenMoment.merge (EdenMoment.single ok3370) (EdenMoment.single ok3371)))
end TiltSeg0842
#print axioms TiltSeg0842.ready
