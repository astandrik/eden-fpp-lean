import TiltDB
import TiltImport
import Zone0733
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1467

private noncomputable def pk5868 : Packet EdenMoment.prices 5868 Bundle0733.v4 :=
  witness% EdenMoment.prices 5868 Zone733.valid4 Bundle0733.v4
private theorem check5868 : test 5868 Bundle0733.v4 (EdenMoment.prices 5868) pk5868.result = true := by decide +kernel
theorem ok5868 : Done EdenMoment.prices 5868 := ⟨Bundle0733.v4,pk5868,check5868⟩

private noncomputable def pk5869 : Packet EdenMoment.prices 5869 Bundle0733.v5 :=
  witness% EdenMoment.prices 5869 Zone733.valid5 Bundle0733.v5
private theorem check5869 : test 5869 Bundle0733.v5 (EdenMoment.prices 5869) pk5869.result = true := by decide +kernel
theorem ok5869 : Done EdenMoment.prices 5869 := ⟨Bundle0733.v5,pk5869,check5869⟩

private noncomputable def pk5870 : Packet EdenMoment.prices 5870 Bundle0733.v6 :=
  witness% EdenMoment.prices 5870 Zone733.valid6 Bundle0733.v6
private theorem check5870 : test 5870 Bundle0733.v6 (EdenMoment.prices 5870) pk5870.result = true := by decide +kernel
theorem ok5870 : Done EdenMoment.prices 5870 := ⟨Bundle0733.v6,pk5870,check5870⟩

private noncomputable def pk5871 : Packet EdenMoment.prices 5871 Bundle0733.v7 :=
  witness% EdenMoment.prices 5871 Zone733.valid7 Bundle0733.v7
private theorem check5871 : test 5871 Bundle0733.v7 (EdenMoment.prices 5871) pk5871.result = true := by decide +kernel
theorem ok5871 : Done EdenMoment.prices 5871 := ⟨Bundle0733.v7,pk5871,check5871⟩
theorem ready : Complete prices 5868 5872 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5868) (EdenMoment.single ok5869)) (EdenMoment.merge (EdenMoment.single ok5870) (EdenMoment.single ok5871)))
end TiltSeg1467
#print axioms TiltSeg1467.ready
