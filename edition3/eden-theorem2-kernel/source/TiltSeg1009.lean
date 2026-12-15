import TiltDB
import TiltImport
import Zone0504
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1009

private noncomputable def pk4036 : Packet EdenMoment.prices 4036 Bundle0504.v4 :=
  witness% EdenMoment.prices 4036 Zone504.valid4 Bundle0504.v4
private theorem check4036 : test 4036 Bundle0504.v4 (EdenMoment.prices 4036) pk4036.result = true := by decide +kernel
theorem ok4036 : Done EdenMoment.prices 4036 := ⟨Bundle0504.v4,pk4036,check4036⟩

private noncomputable def pk4037 : Packet EdenMoment.prices 4037 Bundle0504.v5 :=
  witness% EdenMoment.prices 4037 Zone504.valid5 Bundle0504.v5
private theorem check4037 : test 4037 Bundle0504.v5 (EdenMoment.prices 4037) pk4037.result = true := by decide +kernel
theorem ok4037 : Done EdenMoment.prices 4037 := ⟨Bundle0504.v5,pk4037,check4037⟩

private noncomputable def pk4038 : Packet EdenMoment.prices 4038 Bundle0504.v6 :=
  witness% EdenMoment.prices 4038 Zone504.valid6 Bundle0504.v6
private theorem check4038 : test 4038 Bundle0504.v6 (EdenMoment.prices 4038) pk4038.result = true := by decide +kernel
theorem ok4038 : Done EdenMoment.prices 4038 := ⟨Bundle0504.v6,pk4038,check4038⟩

private noncomputable def pk4039 : Packet EdenMoment.prices 4039 Bundle0504.v7 :=
  witness% EdenMoment.prices 4039 Zone504.valid7 Bundle0504.v7
private theorem check4039 : test 4039 Bundle0504.v7 (EdenMoment.prices 4039) pk4039.result = true := by decide +kernel
theorem ok4039 : Done EdenMoment.prices 4039 := ⟨Bundle0504.v7,pk4039,check4039⟩
theorem ready : Complete prices 4036 4040 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4036) (EdenMoment.single ok4037)) (EdenMoment.merge (EdenMoment.single ok4038) (EdenMoment.single ok4039)))
end TiltSeg1009
#print axioms TiltSeg1009.ready
