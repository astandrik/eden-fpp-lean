import TiltDB
import TiltImport
import Zone0193
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0387

private noncomputable def pk1548 : Packet EdenMoment.prices 1548 Bundle0193.v4 :=
  witness% EdenMoment.prices 1548 Zone193.valid4 Bundle0193.v4
private theorem check1548 : test 1548 Bundle0193.v4 (EdenMoment.prices 1548) pk1548.result = true := by decide +kernel
theorem ok1548 : Done EdenMoment.prices 1548 := ⟨Bundle0193.v4,pk1548,check1548⟩

private noncomputable def pk1549 : Packet EdenMoment.prices 1549 Bundle0193.v5 :=
  witness% EdenMoment.prices 1549 Zone193.valid5 Bundle0193.v5
private theorem check1549 : test 1549 Bundle0193.v5 (EdenMoment.prices 1549) pk1549.result = true := by decide +kernel
theorem ok1549 : Done EdenMoment.prices 1549 := ⟨Bundle0193.v5,pk1549,check1549⟩

private noncomputable def pk1550 : Packet EdenMoment.prices 1550 Bundle0193.v6 :=
  witness% EdenMoment.prices 1550 Zone193.valid6 Bundle0193.v6
private theorem check1550 : test 1550 Bundle0193.v6 (EdenMoment.prices 1550) pk1550.result = true := by decide +kernel
theorem ok1550 : Done EdenMoment.prices 1550 := ⟨Bundle0193.v6,pk1550,check1550⟩

private noncomputable def pk1551 : Packet EdenMoment.prices 1551 Bundle0193.v7 :=
  witness% EdenMoment.prices 1551 Zone193.valid7 Bundle0193.v7
private theorem check1551 : test 1551 Bundle0193.v7 (EdenMoment.prices 1551) pk1551.result = true := by decide +kernel
theorem ok1551 : Done EdenMoment.prices 1551 := ⟨Bundle0193.v7,pk1551,check1551⟩
theorem ready : Complete prices 1548 1552 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1548) (EdenMoment.single ok1549)) (EdenMoment.merge (EdenMoment.single ok1550) (EdenMoment.single ok1551)))
end TiltSeg0387
#print axioms TiltSeg0387.ready
