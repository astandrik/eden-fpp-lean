import TiltDB
import TiltImport
import Zone0066
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0132

private noncomputable def pk528 : Packet EdenMoment.prices 528 Bundle0066.v0 :=
  witness% EdenMoment.prices 528 Zone66.valid0 Bundle0066.v0
private theorem check528 : test 528 Bundle0066.v0 (EdenMoment.prices 528) pk528.result = true := by decide +kernel
theorem ok528 : Done EdenMoment.prices 528 := ⟨Bundle0066.v0,pk528,check528⟩

private noncomputable def pk529 : Packet EdenMoment.prices 529 Bundle0066.v1 :=
  witness% EdenMoment.prices 529 Zone66.valid1 Bundle0066.v1
private theorem check529 : test 529 Bundle0066.v1 (EdenMoment.prices 529) pk529.result = true := by decide +kernel
theorem ok529 : Done EdenMoment.prices 529 := ⟨Bundle0066.v1,pk529,check529⟩

private noncomputable def pk530 : Packet EdenMoment.prices 530 Bundle0066.v2 :=
  witness% EdenMoment.prices 530 Zone66.valid2 Bundle0066.v2
private theorem check530 : test 530 Bundle0066.v2 (EdenMoment.prices 530) pk530.result = true := by decide +kernel
theorem ok530 : Done EdenMoment.prices 530 := ⟨Bundle0066.v2,pk530,check530⟩

private noncomputable def pk531 : Packet EdenMoment.prices 531 Bundle0066.v3 :=
  witness% EdenMoment.prices 531 Zone66.valid3 Bundle0066.v3
private theorem check531 : test 531 Bundle0066.v3 (EdenMoment.prices 531) pk531.result = true := by decide +kernel
theorem ok531 : Done EdenMoment.prices 531 := ⟨Bundle0066.v3,pk531,check531⟩
theorem ready : Complete prices 528 532 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok528) (EdenMoment.single ok529)) (EdenMoment.merge (EdenMoment.single ok530) (EdenMoment.single ok531)))
end TiltSeg0132
#print axioms TiltSeg0132.ready
