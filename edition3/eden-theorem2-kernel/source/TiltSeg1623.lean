import TiltDB
import TiltImport
import Zone0811
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1623

private noncomputable def pk6492 : Packet EdenMoment.prices 6492 Bundle0811.v4 :=
  witness% EdenMoment.prices 6492 Zone811.valid4 Bundle0811.v4
private theorem check6492 : test 6492 Bundle0811.v4 (EdenMoment.prices 6492) pk6492.result = true := by decide +kernel
theorem ok6492 : Done EdenMoment.prices 6492 := ⟨Bundle0811.v4,pk6492,check6492⟩

private noncomputable def pk6493 : Packet EdenMoment.prices 6493 Bundle0811.v5 :=
  witness% EdenMoment.prices 6493 Zone811.valid5 Bundle0811.v5
private theorem check6493 : test 6493 Bundle0811.v5 (EdenMoment.prices 6493) pk6493.result = true := by decide +kernel
theorem ok6493 : Done EdenMoment.prices 6493 := ⟨Bundle0811.v5,pk6493,check6493⟩

private noncomputable def pk6494 : Packet EdenMoment.prices 6494 Bundle0811.v6 :=
  witness% EdenMoment.prices 6494 Zone811.valid6 Bundle0811.v6
private theorem check6494 : test 6494 Bundle0811.v6 (EdenMoment.prices 6494) pk6494.result = true := by decide +kernel
theorem ok6494 : Done EdenMoment.prices 6494 := ⟨Bundle0811.v6,pk6494,check6494⟩

private noncomputable def pk6495 : Packet EdenMoment.prices 6495 Bundle0811.v7 :=
  witness% EdenMoment.prices 6495 Zone811.valid7 Bundle0811.v7
private theorem check6495 : test 6495 Bundle0811.v7 (EdenMoment.prices 6495) pk6495.result = true := by decide +kernel
theorem ok6495 : Done EdenMoment.prices 6495 := ⟨Bundle0811.v7,pk6495,check6495⟩
theorem ready : Complete prices 6492 6496 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6492) (EdenMoment.single ok6493)) (EdenMoment.merge (EdenMoment.single ok6494) (EdenMoment.single ok6495)))
end TiltSeg1623
#print axioms TiltSeg1623.ready
