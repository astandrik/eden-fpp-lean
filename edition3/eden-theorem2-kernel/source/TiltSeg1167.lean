import TiltDB
import TiltImport
import Zone0583
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1167

private noncomputable def pk4668 : Packet EdenMoment.prices 4668 Bundle0583.v4 :=
  witness% EdenMoment.prices 4668 Zone583.valid4 Bundle0583.v4
private theorem check4668 : test 4668 Bundle0583.v4 (EdenMoment.prices 4668) pk4668.result = true := by decide +kernel
theorem ok4668 : Done EdenMoment.prices 4668 := ⟨Bundle0583.v4,pk4668,check4668⟩

private noncomputable def pk4669 : Packet EdenMoment.prices 4669 Bundle0583.v5 :=
  witness% EdenMoment.prices 4669 Zone583.valid5 Bundle0583.v5
private theorem check4669 : test 4669 Bundle0583.v5 (EdenMoment.prices 4669) pk4669.result = true := by decide +kernel
theorem ok4669 : Done EdenMoment.prices 4669 := ⟨Bundle0583.v5,pk4669,check4669⟩

private noncomputable def pk4670 : Packet EdenMoment.prices 4670 Bundle0583.v6 :=
  witness% EdenMoment.prices 4670 Zone583.valid6 Bundle0583.v6
private theorem check4670 : test 4670 Bundle0583.v6 (EdenMoment.prices 4670) pk4670.result = true := by decide +kernel
theorem ok4670 : Done EdenMoment.prices 4670 := ⟨Bundle0583.v6,pk4670,check4670⟩

private noncomputable def pk4671 : Packet EdenMoment.prices 4671 Bundle0583.v7 :=
  witness% EdenMoment.prices 4671 Zone583.valid7 Bundle0583.v7
private theorem check4671 : test 4671 Bundle0583.v7 (EdenMoment.prices 4671) pk4671.result = true := by decide +kernel
theorem ok4671 : Done EdenMoment.prices 4671 := ⟨Bundle0583.v7,pk4671,check4671⟩
theorem ready : Complete prices 4668 4672 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4668) (EdenMoment.single ok4669)) (EdenMoment.merge (EdenMoment.single ok4670) (EdenMoment.single ok4671)))
end TiltSeg1167
#print axioms TiltSeg1167.ready
