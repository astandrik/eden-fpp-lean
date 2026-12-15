import TiltDB
import TiltImport
import Zone0451
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0902

private noncomputable def pk3608 : Packet EdenMoment.prices 3608 Bundle0451.v0 :=
  witness% EdenMoment.prices 3608 Zone451.valid0 Bundle0451.v0
private theorem check3608 : test 3608 Bundle0451.v0 (EdenMoment.prices 3608) pk3608.result = true := by decide +kernel
theorem ok3608 : Done EdenMoment.prices 3608 := ⟨Bundle0451.v0,pk3608,check3608⟩

private noncomputable def pk3609 : Packet EdenMoment.prices 3609 Bundle0451.v1 :=
  witness% EdenMoment.prices 3609 Zone451.valid1 Bundle0451.v1
private theorem check3609 : test 3609 Bundle0451.v1 (EdenMoment.prices 3609) pk3609.result = true := by decide +kernel
theorem ok3609 : Done EdenMoment.prices 3609 := ⟨Bundle0451.v1,pk3609,check3609⟩

private noncomputable def pk3610 : Packet EdenMoment.prices 3610 Bundle0451.v2 :=
  witness% EdenMoment.prices 3610 Zone451.valid2 Bundle0451.v2
private theorem check3610 : test 3610 Bundle0451.v2 (EdenMoment.prices 3610) pk3610.result = true := by decide +kernel
theorem ok3610 : Done EdenMoment.prices 3610 := ⟨Bundle0451.v2,pk3610,check3610⟩

private noncomputable def pk3611 : Packet EdenMoment.prices 3611 Bundle0451.v3 :=
  witness% EdenMoment.prices 3611 Zone451.valid3 Bundle0451.v3
private theorem check3611 : test 3611 Bundle0451.v3 (EdenMoment.prices 3611) pk3611.result = true := by decide +kernel
theorem ok3611 : Done EdenMoment.prices 3611 := ⟨Bundle0451.v3,pk3611,check3611⟩
theorem ready : Complete prices 3608 3612 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3608) (EdenMoment.single ok3609)) (EdenMoment.merge (EdenMoment.single ok3610) (EdenMoment.single ok3611)))
end TiltSeg0902
#print axioms TiltSeg0902.ready
