import TiltDB
import TiltImport
import Zone0608
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1217

private noncomputable def pk4868 : Packet EdenMoment.prices 4868 Bundle0608.v4 :=
  witness% EdenMoment.prices 4868 Zone608.valid4 Bundle0608.v4
private theorem check4868 : test 4868 Bundle0608.v4 (EdenMoment.prices 4868) pk4868.result = true := by decide +kernel
theorem ok4868 : Done EdenMoment.prices 4868 := ⟨Bundle0608.v4,pk4868,check4868⟩

private noncomputable def pk4869 : Packet EdenMoment.prices 4869 Bundle0608.v5 :=
  witness% EdenMoment.prices 4869 Zone608.valid5 Bundle0608.v5
private theorem check4869 : test 4869 Bundle0608.v5 (EdenMoment.prices 4869) pk4869.result = true := by decide +kernel
theorem ok4869 : Done EdenMoment.prices 4869 := ⟨Bundle0608.v5,pk4869,check4869⟩

private noncomputable def pk4870 : Packet EdenMoment.prices 4870 Bundle0608.v6 :=
  witness% EdenMoment.prices 4870 Zone608.valid6 Bundle0608.v6
private theorem check4870 : test 4870 Bundle0608.v6 (EdenMoment.prices 4870) pk4870.result = true := by decide +kernel
theorem ok4870 : Done EdenMoment.prices 4870 := ⟨Bundle0608.v6,pk4870,check4870⟩

private noncomputable def pk4871 : Packet EdenMoment.prices 4871 Bundle0608.v7 :=
  witness% EdenMoment.prices 4871 Zone608.valid7 Bundle0608.v7
private theorem check4871 : test 4871 Bundle0608.v7 (EdenMoment.prices 4871) pk4871.result = true := by decide +kernel
theorem ok4871 : Done EdenMoment.prices 4871 := ⟨Bundle0608.v7,pk4871,check4871⟩
theorem ready : Complete prices 4868 4872 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4868) (EdenMoment.single ok4869)) (EdenMoment.merge (EdenMoment.single ok4870) (EdenMoment.single ok4871)))
end TiltSeg1217
#print axioms TiltSeg1217.ready
