import TiltDB
import TiltImport
import Zone0637
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1274

private noncomputable def pk5096 : Packet EdenMoment.prices 5096 Bundle0637.v0 :=
  witness% EdenMoment.prices 5096 Zone637.valid0 Bundle0637.v0
private theorem check5096 : test 5096 Bundle0637.v0 (EdenMoment.prices 5096) pk5096.result = true := by decide +kernel
theorem ok5096 : Done EdenMoment.prices 5096 := ⟨Bundle0637.v0,pk5096,check5096⟩

private noncomputable def pk5097 : Packet EdenMoment.prices 5097 Bundle0637.v1 :=
  witness% EdenMoment.prices 5097 Zone637.valid1 Bundle0637.v1
private theorem check5097 : test 5097 Bundle0637.v1 (EdenMoment.prices 5097) pk5097.result = true := by decide +kernel
theorem ok5097 : Done EdenMoment.prices 5097 := ⟨Bundle0637.v1,pk5097,check5097⟩

private noncomputable def pk5098 : Packet EdenMoment.prices 5098 Bundle0637.v2 :=
  witness% EdenMoment.prices 5098 Zone637.valid2 Bundle0637.v2
private theorem check5098 : test 5098 Bundle0637.v2 (EdenMoment.prices 5098) pk5098.result = true := by decide +kernel
theorem ok5098 : Done EdenMoment.prices 5098 := ⟨Bundle0637.v2,pk5098,check5098⟩

private noncomputable def pk5099 : Packet EdenMoment.prices 5099 Bundle0637.v3 :=
  witness% EdenMoment.prices 5099 Zone637.valid3 Bundle0637.v3
private theorem check5099 : test 5099 Bundle0637.v3 (EdenMoment.prices 5099) pk5099.result = true := by decide +kernel
theorem ok5099 : Done EdenMoment.prices 5099 := ⟨Bundle0637.v3,pk5099,check5099⟩
theorem ready : Complete prices 5096 5100 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5096) (EdenMoment.single ok5097)) (EdenMoment.merge (EdenMoment.single ok5098) (EdenMoment.single ok5099)))
end TiltSeg1274
#print axioms TiltSeg1274.ready
