import TiltDB
import TiltImport
import Zone0061
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0123

private noncomputable def pk492 : Packet EdenMoment.prices 492 Bundle0061.v4 :=
  witness% EdenMoment.prices 492 Zone61.valid4 Bundle0061.v4
private theorem check492 : test 492 Bundle0061.v4 (EdenMoment.prices 492) pk492.result = true := by decide +kernel
theorem ok492 : Done EdenMoment.prices 492 := ⟨Bundle0061.v4,pk492,check492⟩

private noncomputable def pk493 : Packet EdenMoment.prices 493 Bundle0061.v5 :=
  witness% EdenMoment.prices 493 Zone61.valid5 Bundle0061.v5
private theorem check493 : test 493 Bundle0061.v5 (EdenMoment.prices 493) pk493.result = true := by decide +kernel
theorem ok493 : Done EdenMoment.prices 493 := ⟨Bundle0061.v5,pk493,check493⟩

private noncomputable def pk494 : Packet EdenMoment.prices 494 Bundle0061.v6 :=
  witness% EdenMoment.prices 494 Zone61.valid6 Bundle0061.v6
private theorem check494 : test 494 Bundle0061.v6 (EdenMoment.prices 494) pk494.result = true := by decide +kernel
theorem ok494 : Done EdenMoment.prices 494 := ⟨Bundle0061.v6,pk494,check494⟩

private noncomputable def pk495 : Packet EdenMoment.prices 495 Bundle0061.v7 :=
  witness% EdenMoment.prices 495 Zone61.valid7 Bundle0061.v7
private theorem check495 : test 495 Bundle0061.v7 (EdenMoment.prices 495) pk495.result = true := by decide +kernel
theorem ok495 : Done EdenMoment.prices 495 := ⟨Bundle0061.v7,pk495,check495⟩
theorem ready : Complete prices 492 496 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok492) (EdenMoment.single ok493)) (EdenMoment.merge (EdenMoment.single ok494) (EdenMoment.single ok495)))
end TiltSeg0123
#print axioms TiltSeg0123.ready
