import TiltDB
import TiltImport
import Zone0806
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1612

private noncomputable def pk6448 : Packet EdenMoment.prices 6448 Bundle0806.v0 :=
  witness% EdenMoment.prices 6448 Zone806.valid0 Bundle0806.v0
private theorem check6448 : test 6448 Bundle0806.v0 (EdenMoment.prices 6448) pk6448.result = true := by decide +kernel
theorem ok6448 : Done EdenMoment.prices 6448 := ⟨Bundle0806.v0,pk6448,check6448⟩

private noncomputable def pk6449 : Packet EdenMoment.prices 6449 Bundle0806.v1 :=
  witness% EdenMoment.prices 6449 Zone806.valid1 Bundle0806.v1
private theorem check6449 : test 6449 Bundle0806.v1 (EdenMoment.prices 6449) pk6449.result = true := by decide +kernel
theorem ok6449 : Done EdenMoment.prices 6449 := ⟨Bundle0806.v1,pk6449,check6449⟩

private noncomputable def pk6450 : Packet EdenMoment.prices 6450 Bundle0806.v2 :=
  witness% EdenMoment.prices 6450 Zone806.valid2 Bundle0806.v2
private theorem check6450 : test 6450 Bundle0806.v2 (EdenMoment.prices 6450) pk6450.result = true := by decide +kernel
theorem ok6450 : Done EdenMoment.prices 6450 := ⟨Bundle0806.v2,pk6450,check6450⟩

private noncomputable def pk6451 : Packet EdenMoment.prices 6451 Bundle0806.v3 :=
  witness% EdenMoment.prices 6451 Zone806.valid3 Bundle0806.v3
private theorem check6451 : test 6451 Bundle0806.v3 (EdenMoment.prices 6451) pk6451.result = true := by decide +kernel
theorem ok6451 : Done EdenMoment.prices 6451 := ⟨Bundle0806.v3,pk6451,check6451⟩
theorem ready : Complete prices 6448 6452 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6448) (EdenMoment.single ok6449)) (EdenMoment.merge (EdenMoment.single ok6450) (EdenMoment.single ok6451)))
end TiltSeg1612
#print axioms TiltSeg1612.ready
