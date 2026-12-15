import TiltDB
import TiltImport
import Zone0318
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0637

private noncomputable def pk2548 : Packet EdenMoment.prices 2548 Bundle0318.v4 :=
  witness% EdenMoment.prices 2548 Zone318.valid4 Bundle0318.v4
private theorem check2548 : test 2548 Bundle0318.v4 (EdenMoment.prices 2548) pk2548.result = true := by decide +kernel
theorem ok2548 : Done EdenMoment.prices 2548 := ⟨Bundle0318.v4,pk2548,check2548⟩

private noncomputable def pk2549 : Packet EdenMoment.prices 2549 Bundle0318.v5 :=
  witness% EdenMoment.prices 2549 Zone318.valid5 Bundle0318.v5
private theorem check2549 : test 2549 Bundle0318.v5 (EdenMoment.prices 2549) pk2549.result = true := by decide +kernel
theorem ok2549 : Done EdenMoment.prices 2549 := ⟨Bundle0318.v5,pk2549,check2549⟩

private noncomputable def pk2550 : Packet EdenMoment.prices 2550 Bundle0318.v6 :=
  witness% EdenMoment.prices 2550 Zone318.valid6 Bundle0318.v6
private theorem check2550 : test 2550 Bundle0318.v6 (EdenMoment.prices 2550) pk2550.result = true := by decide +kernel
theorem ok2550 : Done EdenMoment.prices 2550 := ⟨Bundle0318.v6,pk2550,check2550⟩

private noncomputable def pk2551 : Packet EdenMoment.prices 2551 Bundle0318.v7 :=
  witness% EdenMoment.prices 2551 Zone318.valid7 Bundle0318.v7
private theorem check2551 : test 2551 Bundle0318.v7 (EdenMoment.prices 2551) pk2551.result = true := by decide +kernel
theorem ok2551 : Done EdenMoment.prices 2551 := ⟨Bundle0318.v7,pk2551,check2551⟩
theorem ready : Complete prices 2548 2552 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2548) (EdenMoment.single ok2549)) (EdenMoment.merge (EdenMoment.single ok2550) (EdenMoment.single ok2551)))
end TiltSeg0637
#print axioms TiltSeg0637.ready
