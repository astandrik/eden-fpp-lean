import TiltDB
import TiltImport
import Zone0581
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1163

private noncomputable def pk4652 : Packet EdenMoment.prices 4652 Bundle0581.v4 :=
  witness% EdenMoment.prices 4652 Zone581.valid4 Bundle0581.v4
private theorem check4652 : test 4652 Bundle0581.v4 (EdenMoment.prices 4652) pk4652.result = true := by decide +kernel
theorem ok4652 : Done EdenMoment.prices 4652 := ⟨Bundle0581.v4,pk4652,check4652⟩

private noncomputable def pk4653 : Packet EdenMoment.prices 4653 Bundle0581.v5 :=
  witness% EdenMoment.prices 4653 Zone581.valid5 Bundle0581.v5
private theorem check4653 : test 4653 Bundle0581.v5 (EdenMoment.prices 4653) pk4653.result = true := by decide +kernel
theorem ok4653 : Done EdenMoment.prices 4653 := ⟨Bundle0581.v5,pk4653,check4653⟩

private noncomputable def pk4654 : Packet EdenMoment.prices 4654 Bundle0581.v6 :=
  witness% EdenMoment.prices 4654 Zone581.valid6 Bundle0581.v6
private theorem check4654 : test 4654 Bundle0581.v6 (EdenMoment.prices 4654) pk4654.result = true := by decide +kernel
theorem ok4654 : Done EdenMoment.prices 4654 := ⟨Bundle0581.v6,pk4654,check4654⟩

private noncomputable def pk4655 : Packet EdenMoment.prices 4655 Bundle0581.v7 :=
  witness% EdenMoment.prices 4655 Zone581.valid7 Bundle0581.v7
private theorem check4655 : test 4655 Bundle0581.v7 (EdenMoment.prices 4655) pk4655.result = true := by decide +kernel
theorem ok4655 : Done EdenMoment.prices 4655 := ⟨Bundle0581.v7,pk4655,check4655⟩
theorem ready : Complete prices 4652 4656 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4652) (EdenMoment.single ok4653)) (EdenMoment.merge (EdenMoment.single ok4654) (EdenMoment.single ok4655)))
end TiltSeg1163
#print axioms TiltSeg1163.ready
