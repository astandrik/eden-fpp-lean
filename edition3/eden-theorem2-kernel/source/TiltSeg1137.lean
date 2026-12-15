import TiltDB
import TiltImport
import Zone0568
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1137

private noncomputable def pk4548 : Packet EdenMoment.prices 4548 Bundle0568.v4 :=
  witness% EdenMoment.prices 4548 Zone568.valid4 Bundle0568.v4
private theorem check4548 : test 4548 Bundle0568.v4 (EdenMoment.prices 4548) pk4548.result = true := by decide +kernel
theorem ok4548 : Done EdenMoment.prices 4548 := ⟨Bundle0568.v4,pk4548,check4548⟩

private noncomputable def pk4549 : Packet EdenMoment.prices 4549 Bundle0568.v5 :=
  witness% EdenMoment.prices 4549 Zone568.valid5 Bundle0568.v5
private theorem check4549 : test 4549 Bundle0568.v5 (EdenMoment.prices 4549) pk4549.result = true := by decide +kernel
theorem ok4549 : Done EdenMoment.prices 4549 := ⟨Bundle0568.v5,pk4549,check4549⟩

private noncomputable def pk4550 : Packet EdenMoment.prices 4550 Bundle0568.v6 :=
  witness% EdenMoment.prices 4550 Zone568.valid6 Bundle0568.v6
private theorem check4550 : test 4550 Bundle0568.v6 (EdenMoment.prices 4550) pk4550.result = true := by decide +kernel
theorem ok4550 : Done EdenMoment.prices 4550 := ⟨Bundle0568.v6,pk4550,check4550⟩

private noncomputable def pk4551 : Packet EdenMoment.prices 4551 Bundle0568.v7 :=
  witness% EdenMoment.prices 4551 Zone568.valid7 Bundle0568.v7
private theorem check4551 : test 4551 Bundle0568.v7 (EdenMoment.prices 4551) pk4551.result = true := by decide +kernel
theorem ok4551 : Done EdenMoment.prices 4551 := ⟨Bundle0568.v7,pk4551,check4551⟩
theorem ready : Complete prices 4548 4552 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4548) (EdenMoment.single ok4549)) (EdenMoment.merge (EdenMoment.single ok4550) (EdenMoment.single ok4551)))
end TiltSeg1137
#print axioms TiltSeg1137.ready
