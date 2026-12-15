import TiltDB
import TiltImport
import Zone0677
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1354

private noncomputable def pk5416 : Packet EdenMoment.prices 5416 Bundle0677.v0 :=
  witness% EdenMoment.prices 5416 Zone677.valid0 Bundle0677.v0
private theorem check5416 : test 5416 Bundle0677.v0 (EdenMoment.prices 5416) pk5416.result = true := by decide +kernel
theorem ok5416 : Done EdenMoment.prices 5416 := ⟨Bundle0677.v0,pk5416,check5416⟩

private noncomputable def pk5417 : Packet EdenMoment.prices 5417 Bundle0677.v1 :=
  witness% EdenMoment.prices 5417 Zone677.valid1 Bundle0677.v1
private theorem check5417 : test 5417 Bundle0677.v1 (EdenMoment.prices 5417) pk5417.result = true := by decide +kernel
theorem ok5417 : Done EdenMoment.prices 5417 := ⟨Bundle0677.v1,pk5417,check5417⟩

private noncomputable def pk5418 : Packet EdenMoment.prices 5418 Bundle0677.v2 :=
  witness% EdenMoment.prices 5418 Zone677.valid2 Bundle0677.v2
private theorem check5418 : test 5418 Bundle0677.v2 (EdenMoment.prices 5418) pk5418.result = true := by decide +kernel
theorem ok5418 : Done EdenMoment.prices 5418 := ⟨Bundle0677.v2,pk5418,check5418⟩

private noncomputable def pk5419 : Packet EdenMoment.prices 5419 Bundle0677.v3 :=
  witness% EdenMoment.prices 5419 Zone677.valid3 Bundle0677.v3
private theorem check5419 : test 5419 Bundle0677.v3 (EdenMoment.prices 5419) pk5419.result = true := by decide +kernel
theorem ok5419 : Done EdenMoment.prices 5419 := ⟨Bundle0677.v3,pk5419,check5419⟩
theorem ready : Complete prices 5416 5420 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5416) (EdenMoment.single ok5417)) (EdenMoment.merge (EdenMoment.single ok5418) (EdenMoment.single ok5419)))
end TiltSeg1354
#print axioms TiltSeg1354.ready
