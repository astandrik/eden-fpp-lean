import TiltDB
import TiltImport
import Zone0052
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0104

private noncomputable def pk416 : Packet EdenMoment.prices 416 Bundle0052.v0 :=
  witness% EdenMoment.prices 416 Zone52.valid0 Bundle0052.v0
private theorem check416 : test 416 Bundle0052.v0 (EdenMoment.prices 416) pk416.result = true := by decide +kernel
theorem ok416 : Done EdenMoment.prices 416 := ⟨Bundle0052.v0,pk416,check416⟩

private noncomputable def pk417 : Packet EdenMoment.prices 417 Bundle0052.v1 :=
  witness% EdenMoment.prices 417 Zone52.valid1 Bundle0052.v1
private theorem check417 : test 417 Bundle0052.v1 (EdenMoment.prices 417) pk417.result = true := by decide +kernel
theorem ok417 : Done EdenMoment.prices 417 := ⟨Bundle0052.v1,pk417,check417⟩

private noncomputable def pk418 : Packet EdenMoment.prices 418 Bundle0052.v2 :=
  witness% EdenMoment.prices 418 Zone52.valid2 Bundle0052.v2
private theorem check418 : test 418 Bundle0052.v2 (EdenMoment.prices 418) pk418.result = true := by decide +kernel
theorem ok418 : Done EdenMoment.prices 418 := ⟨Bundle0052.v2,pk418,check418⟩

private noncomputable def pk419 : Packet EdenMoment.prices 419 Bundle0052.v3 :=
  witness% EdenMoment.prices 419 Zone52.valid3 Bundle0052.v3
private theorem check419 : test 419 Bundle0052.v3 (EdenMoment.prices 419) pk419.result = true := by decide +kernel
theorem ok419 : Done EdenMoment.prices 419 := ⟨Bundle0052.v3,pk419,check419⟩
theorem ready : Complete prices 416 420 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok416) (EdenMoment.single ok417)) (EdenMoment.merge (EdenMoment.single ok418) (EdenMoment.single ok419)))
end TiltSeg0104
#print axioms TiltSeg0104.ready
