import TiltDB
import TiltImport
import Zone0056
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0112

private noncomputable def pk448 : Packet EdenMoment.prices 448 Bundle0056.v0 :=
  witness% EdenMoment.prices 448 Zone56.valid0 Bundle0056.v0
private theorem check448 : test 448 Bundle0056.v0 (EdenMoment.prices 448) pk448.result = true := by decide +kernel
theorem ok448 : Done EdenMoment.prices 448 := ⟨Bundle0056.v0,pk448,check448⟩

private noncomputable def pk449 : Packet EdenMoment.prices 449 Bundle0056.v1 :=
  witness% EdenMoment.prices 449 Zone56.valid1 Bundle0056.v1
private theorem check449 : test 449 Bundle0056.v1 (EdenMoment.prices 449) pk449.result = true := by decide +kernel
theorem ok449 : Done EdenMoment.prices 449 := ⟨Bundle0056.v1,pk449,check449⟩

private noncomputable def pk450 : Packet EdenMoment.prices 450 Bundle0056.v2 :=
  witness% EdenMoment.prices 450 Zone56.valid2 Bundle0056.v2
private theorem check450 : test 450 Bundle0056.v2 (EdenMoment.prices 450) pk450.result = true := by decide +kernel
theorem ok450 : Done EdenMoment.prices 450 := ⟨Bundle0056.v2,pk450,check450⟩

private noncomputable def pk451 : Packet EdenMoment.prices 451 Bundle0056.v3 :=
  witness% EdenMoment.prices 451 Zone56.valid3 Bundle0056.v3
private theorem check451 : test 451 Bundle0056.v3 (EdenMoment.prices 451) pk451.result = true := by decide +kernel
theorem ok451 : Done EdenMoment.prices 451 := ⟨Bundle0056.v3,pk451,check451⟩
theorem ready : Complete prices 448 452 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok448) (EdenMoment.single ok449)) (EdenMoment.merge (EdenMoment.single ok450) (EdenMoment.single ok451)))
end TiltSeg0112
#print axioms TiltSeg0112.ready
