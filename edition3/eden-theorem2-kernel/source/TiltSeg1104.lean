import TiltDB
import TiltImport
import Zone0552
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1104

private noncomputable def pk4416 : Packet EdenMoment.prices 4416 Bundle0552.v0 :=
  witness% EdenMoment.prices 4416 Zone552.valid0 Bundle0552.v0
private theorem check4416 : test 4416 Bundle0552.v0 (EdenMoment.prices 4416) pk4416.result = true := by decide +kernel
theorem ok4416 : Done EdenMoment.prices 4416 := ⟨Bundle0552.v0,pk4416,check4416⟩

private noncomputable def pk4417 : Packet EdenMoment.prices 4417 Bundle0552.v1 :=
  witness% EdenMoment.prices 4417 Zone552.valid1 Bundle0552.v1
private theorem check4417 : test 4417 Bundle0552.v1 (EdenMoment.prices 4417) pk4417.result = true := by decide +kernel
theorem ok4417 : Done EdenMoment.prices 4417 := ⟨Bundle0552.v1,pk4417,check4417⟩

private noncomputable def pk4418 : Packet EdenMoment.prices 4418 Bundle0552.v2 :=
  witness% EdenMoment.prices 4418 Zone552.valid2 Bundle0552.v2
private theorem check4418 : test 4418 Bundle0552.v2 (EdenMoment.prices 4418) pk4418.result = true := by decide +kernel
theorem ok4418 : Done EdenMoment.prices 4418 := ⟨Bundle0552.v2,pk4418,check4418⟩

private noncomputable def pk4419 : Packet EdenMoment.prices 4419 Bundle0552.v3 :=
  witness% EdenMoment.prices 4419 Zone552.valid3 Bundle0552.v3
private theorem check4419 : test 4419 Bundle0552.v3 (EdenMoment.prices 4419) pk4419.result = true := by decide +kernel
theorem ok4419 : Done EdenMoment.prices 4419 := ⟨Bundle0552.v3,pk4419,check4419⟩
theorem ready : Complete prices 4416 4420 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4416) (EdenMoment.single ok4417)) (EdenMoment.merge (EdenMoment.single ok4418) (EdenMoment.single ok4419)))
end TiltSeg1104
#print axioms TiltSeg1104.ready
