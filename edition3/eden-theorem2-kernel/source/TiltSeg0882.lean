import TiltDB
import TiltImport
import Zone0441
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0882

private noncomputable def pk3528 : Packet EdenMoment.prices 3528 Bundle0441.v0 :=
  witness% EdenMoment.prices 3528 Zone441.valid0 Bundle0441.v0
private theorem check3528 : test 3528 Bundle0441.v0 (EdenMoment.prices 3528) pk3528.result = true := by decide +kernel
theorem ok3528 : Done EdenMoment.prices 3528 := ⟨Bundle0441.v0,pk3528,check3528⟩

private noncomputable def pk3529 : Packet EdenMoment.prices 3529 Bundle0441.v1 :=
  witness% EdenMoment.prices 3529 Zone441.valid1 Bundle0441.v1
private theorem check3529 : test 3529 Bundle0441.v1 (EdenMoment.prices 3529) pk3529.result = true := by decide +kernel
theorem ok3529 : Done EdenMoment.prices 3529 := ⟨Bundle0441.v1,pk3529,check3529⟩

private noncomputable def pk3530 : Packet EdenMoment.prices 3530 Bundle0441.v2 :=
  witness% EdenMoment.prices 3530 Zone441.valid2 Bundle0441.v2
private theorem check3530 : test 3530 Bundle0441.v2 (EdenMoment.prices 3530) pk3530.result = true := by decide +kernel
theorem ok3530 : Done EdenMoment.prices 3530 := ⟨Bundle0441.v2,pk3530,check3530⟩

private noncomputable def pk3531 : Packet EdenMoment.prices 3531 Bundle0441.v3 :=
  witness% EdenMoment.prices 3531 Zone441.valid3 Bundle0441.v3
private theorem check3531 : test 3531 Bundle0441.v3 (EdenMoment.prices 3531) pk3531.result = true := by decide +kernel
theorem ok3531 : Done EdenMoment.prices 3531 := ⟨Bundle0441.v3,pk3531,check3531⟩
theorem ready : Complete prices 3528 3532 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3528) (EdenMoment.single ok3529)) (EdenMoment.merge (EdenMoment.single ok3530) (EdenMoment.single ok3531)))
end TiltSeg0882
#print axioms TiltSeg0882.ready
