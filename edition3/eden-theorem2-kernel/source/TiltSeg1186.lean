import TiltDB
import TiltImport
import Zone0593
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1186

private noncomputable def pk4744 : Packet EdenMoment.prices 4744 Bundle0593.v0 :=
  witness% EdenMoment.prices 4744 Zone593.valid0 Bundle0593.v0
private theorem check4744 : test 4744 Bundle0593.v0 (EdenMoment.prices 4744) pk4744.result = true := by decide +kernel
theorem ok4744 : Done EdenMoment.prices 4744 := ⟨Bundle0593.v0,pk4744,check4744⟩

private noncomputable def pk4745 : Packet EdenMoment.prices 4745 Bundle0593.v1 :=
  witness% EdenMoment.prices 4745 Zone593.valid1 Bundle0593.v1
private theorem check4745 : test 4745 Bundle0593.v1 (EdenMoment.prices 4745) pk4745.result = true := by decide +kernel
theorem ok4745 : Done EdenMoment.prices 4745 := ⟨Bundle0593.v1,pk4745,check4745⟩

private noncomputable def pk4746 : Packet EdenMoment.prices 4746 Bundle0593.v2 :=
  witness% EdenMoment.prices 4746 Zone593.valid2 Bundle0593.v2
private theorem check4746 : test 4746 Bundle0593.v2 (EdenMoment.prices 4746) pk4746.result = true := by decide +kernel
theorem ok4746 : Done EdenMoment.prices 4746 := ⟨Bundle0593.v2,pk4746,check4746⟩

private noncomputable def pk4747 : Packet EdenMoment.prices 4747 Bundle0593.v3 :=
  witness% EdenMoment.prices 4747 Zone593.valid3 Bundle0593.v3
private theorem check4747 : test 4747 Bundle0593.v3 (EdenMoment.prices 4747) pk4747.result = true := by decide +kernel
theorem ok4747 : Done EdenMoment.prices 4747 := ⟨Bundle0593.v3,pk4747,check4747⟩
theorem ready : Complete prices 4744 4748 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4744) (EdenMoment.single ok4745)) (EdenMoment.merge (EdenMoment.single ok4746) (EdenMoment.single ok4747)))
end TiltSeg1186
#print axioms TiltSeg1186.ready
