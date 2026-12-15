import TiltDB
import TiltImport
import Zone0380
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0760

private noncomputable def pk3040 : Packet EdenMoment.prices 3040 Bundle0380.v0 :=
  witness% EdenMoment.prices 3040 Zone380.valid0 Bundle0380.v0
private theorem check3040 : test 3040 Bundle0380.v0 (EdenMoment.prices 3040) pk3040.result = true := by decide +kernel
theorem ok3040 : Done EdenMoment.prices 3040 := ⟨Bundle0380.v0,pk3040,check3040⟩

private noncomputable def pk3041 : Packet EdenMoment.prices 3041 Bundle0380.v1 :=
  witness% EdenMoment.prices 3041 Zone380.valid1 Bundle0380.v1
private theorem check3041 : test 3041 Bundle0380.v1 (EdenMoment.prices 3041) pk3041.result = true := by decide +kernel
theorem ok3041 : Done EdenMoment.prices 3041 := ⟨Bundle0380.v1,pk3041,check3041⟩

private noncomputable def pk3042 : Packet EdenMoment.prices 3042 Bundle0380.v2 :=
  witness% EdenMoment.prices 3042 Zone380.valid2 Bundle0380.v2
private theorem check3042 : test 3042 Bundle0380.v2 (EdenMoment.prices 3042) pk3042.result = true := by decide +kernel
theorem ok3042 : Done EdenMoment.prices 3042 := ⟨Bundle0380.v2,pk3042,check3042⟩

private noncomputable def pk3043 : Packet EdenMoment.prices 3043 Bundle0380.v3 :=
  witness% EdenMoment.prices 3043 Zone380.valid3 Bundle0380.v3
private theorem check3043 : test 3043 Bundle0380.v3 (EdenMoment.prices 3043) pk3043.result = true := by decide +kernel
theorem ok3043 : Done EdenMoment.prices 3043 := ⟨Bundle0380.v3,pk3043,check3043⟩
theorem ready : Complete prices 3040 3044 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3040) (EdenMoment.single ok3041)) (EdenMoment.merge (EdenMoment.single ok3042) (EdenMoment.single ok3043)))
end TiltSeg0760
#print axioms TiltSeg0760.ready
