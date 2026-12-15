import TiltDB
import TiltImport
import Zone0658
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1317

private noncomputable def pk5268 : Packet EdenMoment.prices 5268 Bundle0658.v4 :=
  witness% EdenMoment.prices 5268 Zone658.valid4 Bundle0658.v4
private theorem check5268 : test 5268 Bundle0658.v4 (EdenMoment.prices 5268) pk5268.result = true := by decide +kernel
theorem ok5268 : Done EdenMoment.prices 5268 := ⟨Bundle0658.v4,pk5268,check5268⟩

private noncomputable def pk5269 : Packet EdenMoment.prices 5269 Bundle0658.v5 :=
  witness% EdenMoment.prices 5269 Zone658.valid5 Bundle0658.v5
private theorem check5269 : test 5269 Bundle0658.v5 (EdenMoment.prices 5269) pk5269.result = true := by decide +kernel
theorem ok5269 : Done EdenMoment.prices 5269 := ⟨Bundle0658.v5,pk5269,check5269⟩

private noncomputable def pk5270 : Packet EdenMoment.prices 5270 Bundle0658.v6 :=
  witness% EdenMoment.prices 5270 Zone658.valid6 Bundle0658.v6
private theorem check5270 : test 5270 Bundle0658.v6 (EdenMoment.prices 5270) pk5270.result = true := by decide +kernel
theorem ok5270 : Done EdenMoment.prices 5270 := ⟨Bundle0658.v6,pk5270,check5270⟩

private noncomputable def pk5271 : Packet EdenMoment.prices 5271 Bundle0658.v7 :=
  witness% EdenMoment.prices 5271 Zone658.valid7 Bundle0658.v7
private theorem check5271 : test 5271 Bundle0658.v7 (EdenMoment.prices 5271) pk5271.result = true := by decide +kernel
theorem ok5271 : Done EdenMoment.prices 5271 := ⟨Bundle0658.v7,pk5271,check5271⟩
theorem ready : Complete prices 5268 5272 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5268) (EdenMoment.single ok5269)) (EdenMoment.merge (EdenMoment.single ok5270) (EdenMoment.single ok5271)))
end TiltSeg1317
#print axioms TiltSeg1317.ready
