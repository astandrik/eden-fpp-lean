import TiltDB
import TiltImport
import Zone0402
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0804

private noncomputable def pk3216 : Packet EdenMoment.prices 3216 Bundle0402.v0 :=
  witness% EdenMoment.prices 3216 Zone402.valid0 Bundle0402.v0
private theorem check3216 : test 3216 Bundle0402.v0 (EdenMoment.prices 3216) pk3216.result = true := by decide +kernel
theorem ok3216 : Done EdenMoment.prices 3216 := ⟨Bundle0402.v0,pk3216,check3216⟩

private noncomputable def pk3217 : Packet EdenMoment.prices 3217 Bundle0402.v1 :=
  witness% EdenMoment.prices 3217 Zone402.valid1 Bundle0402.v1
private theorem check3217 : test 3217 Bundle0402.v1 (EdenMoment.prices 3217) pk3217.result = true := by decide +kernel
theorem ok3217 : Done EdenMoment.prices 3217 := ⟨Bundle0402.v1,pk3217,check3217⟩

private noncomputable def pk3218 : Packet EdenMoment.prices 3218 Bundle0402.v2 :=
  witness% EdenMoment.prices 3218 Zone402.valid2 Bundle0402.v2
private theorem check3218 : test 3218 Bundle0402.v2 (EdenMoment.prices 3218) pk3218.result = true := by decide +kernel
theorem ok3218 : Done EdenMoment.prices 3218 := ⟨Bundle0402.v2,pk3218,check3218⟩

private noncomputable def pk3219 : Packet EdenMoment.prices 3219 Bundle0402.v3 :=
  witness% EdenMoment.prices 3219 Zone402.valid3 Bundle0402.v3
private theorem check3219 : test 3219 Bundle0402.v3 (EdenMoment.prices 3219) pk3219.result = true := by decide +kernel
theorem ok3219 : Done EdenMoment.prices 3219 := ⟨Bundle0402.v3,pk3219,check3219⟩
theorem ready : Complete prices 3216 3220 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3216) (EdenMoment.single ok3217)) (EdenMoment.merge (EdenMoment.single ok3218) (EdenMoment.single ok3219)))
end TiltSeg0804
#print axioms TiltSeg0804.ready
