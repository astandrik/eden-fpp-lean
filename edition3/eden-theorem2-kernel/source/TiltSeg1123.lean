import TiltDB
import TiltImport
import Zone0561
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1123

private noncomputable def pk4492 : Packet EdenMoment.prices 4492 Bundle0561.v4 :=
  witness% EdenMoment.prices 4492 Zone561.valid4 Bundle0561.v4
private theorem check4492 : test 4492 Bundle0561.v4 (EdenMoment.prices 4492) pk4492.result = true := by decide +kernel
theorem ok4492 : Done EdenMoment.prices 4492 := ⟨Bundle0561.v4,pk4492,check4492⟩

private noncomputable def pk4493 : Packet EdenMoment.prices 4493 Bundle0561.v5 :=
  witness% EdenMoment.prices 4493 Zone561.valid5 Bundle0561.v5
private theorem check4493 : test 4493 Bundle0561.v5 (EdenMoment.prices 4493) pk4493.result = true := by decide +kernel
theorem ok4493 : Done EdenMoment.prices 4493 := ⟨Bundle0561.v5,pk4493,check4493⟩

private noncomputable def pk4494 : Packet EdenMoment.prices 4494 Bundle0561.v6 :=
  witness% EdenMoment.prices 4494 Zone561.valid6 Bundle0561.v6
private theorem check4494 : test 4494 Bundle0561.v6 (EdenMoment.prices 4494) pk4494.result = true := by decide +kernel
theorem ok4494 : Done EdenMoment.prices 4494 := ⟨Bundle0561.v6,pk4494,check4494⟩

private noncomputable def pk4495 : Packet EdenMoment.prices 4495 Bundle0561.v7 :=
  witness% EdenMoment.prices 4495 Zone561.valid7 Bundle0561.v7
private theorem check4495 : test 4495 Bundle0561.v7 (EdenMoment.prices 4495) pk4495.result = true := by decide +kernel
theorem ok4495 : Done EdenMoment.prices 4495 := ⟨Bundle0561.v7,pk4495,check4495⟩
theorem ready : Complete prices 4492 4496 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4492) (EdenMoment.single ok4493)) (EdenMoment.merge (EdenMoment.single ok4494) (EdenMoment.single ok4495)))
end TiltSeg1123
#print axioms TiltSeg1123.ready
