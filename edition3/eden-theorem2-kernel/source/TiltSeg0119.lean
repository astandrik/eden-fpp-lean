import TiltDB
import TiltImport
import Zone0059
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0119

private noncomputable def pk476 : Packet EdenMoment.prices 476 Bundle0059.v4 :=
  witness% EdenMoment.prices 476 Zone59.valid4 Bundle0059.v4
private theorem check476 : test 476 Bundle0059.v4 (EdenMoment.prices 476) pk476.result = true := by decide +kernel
theorem ok476 : Done EdenMoment.prices 476 := ⟨Bundle0059.v4,pk476,check476⟩

private noncomputable def pk477 : Packet EdenMoment.prices 477 Bundle0059.v5 :=
  witness% EdenMoment.prices 477 Zone59.valid5 Bundle0059.v5
private theorem check477 : test 477 Bundle0059.v5 (EdenMoment.prices 477) pk477.result = true := by decide +kernel
theorem ok477 : Done EdenMoment.prices 477 := ⟨Bundle0059.v5,pk477,check477⟩

private noncomputable def pk478 : Packet EdenMoment.prices 478 Bundle0059.v6 :=
  witness% EdenMoment.prices 478 Zone59.valid6 Bundle0059.v6
private theorem check478 : test 478 Bundle0059.v6 (EdenMoment.prices 478) pk478.result = true := by decide +kernel
theorem ok478 : Done EdenMoment.prices 478 := ⟨Bundle0059.v6,pk478,check478⟩

private noncomputable def pk479 : Packet EdenMoment.prices 479 Bundle0059.v7 :=
  witness% EdenMoment.prices 479 Zone59.valid7 Bundle0059.v7
private theorem check479 : test 479 Bundle0059.v7 (EdenMoment.prices 479) pk479.result = true := by decide +kernel
theorem ok479 : Done EdenMoment.prices 479 := ⟨Bundle0059.v7,pk479,check479⟩
theorem ready : Complete prices 476 480 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok476) (EdenMoment.single ok477)) (EdenMoment.merge (EdenMoment.single ok478) (EdenMoment.single ok479)))
end TiltSeg0119
#print axioms TiltSeg0119.ready
