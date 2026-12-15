import TiltDB
import TiltImport
import Zone0629
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1259

private noncomputable def pk5036 : Packet EdenMoment.prices 5036 Bundle0629.v4 :=
  witness% EdenMoment.prices 5036 Zone629.valid4 Bundle0629.v4
private theorem check5036 : test 5036 Bundle0629.v4 (EdenMoment.prices 5036) pk5036.result = true := by decide +kernel
theorem ok5036 : Done EdenMoment.prices 5036 := ⟨Bundle0629.v4,pk5036,check5036⟩

private noncomputable def pk5037 : Packet EdenMoment.prices 5037 Bundle0629.v5 :=
  witness% EdenMoment.prices 5037 Zone629.valid5 Bundle0629.v5
private theorem check5037 : test 5037 Bundle0629.v5 (EdenMoment.prices 5037) pk5037.result = true := by decide +kernel
theorem ok5037 : Done EdenMoment.prices 5037 := ⟨Bundle0629.v5,pk5037,check5037⟩

private noncomputable def pk5038 : Packet EdenMoment.prices 5038 Bundle0629.v6 :=
  witness% EdenMoment.prices 5038 Zone629.valid6 Bundle0629.v6
private theorem check5038 : test 5038 Bundle0629.v6 (EdenMoment.prices 5038) pk5038.result = true := by decide +kernel
theorem ok5038 : Done EdenMoment.prices 5038 := ⟨Bundle0629.v6,pk5038,check5038⟩

private noncomputable def pk5039 : Packet EdenMoment.prices 5039 Bundle0629.v7 :=
  witness% EdenMoment.prices 5039 Zone629.valid7 Bundle0629.v7
private theorem check5039 : test 5039 Bundle0629.v7 (EdenMoment.prices 5039) pk5039.result = true := by decide +kernel
theorem ok5039 : Done EdenMoment.prices 5039 := ⟨Bundle0629.v7,pk5039,check5039⟩
theorem ready : Complete prices 5036 5040 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5036) (EdenMoment.single ok5037)) (EdenMoment.merge (EdenMoment.single ok5038) (EdenMoment.single ok5039)))
end TiltSeg1259
#print axioms TiltSeg1259.ready
