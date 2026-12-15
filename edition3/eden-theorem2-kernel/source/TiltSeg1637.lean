import TiltDB
import TiltImport
import Zone0818
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1637

private noncomputable def pk6548 : Packet EdenMoment.prices 6548 Bundle0818.v4 :=
  witness% EdenMoment.prices 6548 Zone818.valid4 Bundle0818.v4
private theorem check6548 : test 6548 Bundle0818.v4 (EdenMoment.prices 6548) pk6548.result = true := by decide +kernel
theorem ok6548 : Done EdenMoment.prices 6548 := ⟨Bundle0818.v4,pk6548,check6548⟩

private noncomputable def pk6549 : Packet EdenMoment.prices 6549 Bundle0818.v5 :=
  witness% EdenMoment.prices 6549 Zone818.valid5 Bundle0818.v5
private theorem check6549 : test 6549 Bundle0818.v5 (EdenMoment.prices 6549) pk6549.result = true := by decide +kernel
theorem ok6549 : Done EdenMoment.prices 6549 := ⟨Bundle0818.v5,pk6549,check6549⟩

private noncomputable def pk6550 : Packet EdenMoment.prices 6550 Bundle0818.v6 :=
  witness% EdenMoment.prices 6550 Zone818.valid6 Bundle0818.v6
private theorem check6550 : test 6550 Bundle0818.v6 (EdenMoment.prices 6550) pk6550.result = true := by decide +kernel
theorem ok6550 : Done EdenMoment.prices 6550 := ⟨Bundle0818.v6,pk6550,check6550⟩

private noncomputable def pk6551 : Packet EdenMoment.prices 6551 Bundle0818.v7 :=
  witness% EdenMoment.prices 6551 Zone818.valid7 Bundle0818.v7
private theorem check6551 : test 6551 Bundle0818.v7 (EdenMoment.prices 6551) pk6551.result = true := by decide +kernel
theorem ok6551 : Done EdenMoment.prices 6551 := ⟨Bundle0818.v7,pk6551,check6551⟩
theorem ready : Complete prices 6548 6552 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6548) (EdenMoment.single ok6549)) (EdenMoment.merge (EdenMoment.single ok6550) (EdenMoment.single ok6551)))
end TiltSeg1637
#print axioms TiltSeg1637.ready
