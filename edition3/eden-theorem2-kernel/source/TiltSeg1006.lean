import TiltDB
import TiltImport
import Zone0503
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1006

private noncomputable def pk4024 : Packet EdenMoment.prices 4024 Bundle0503.v0 :=
  witness% EdenMoment.prices 4024 Zone503.valid0 Bundle0503.v0
private theorem check4024 : test 4024 Bundle0503.v0 (EdenMoment.prices 4024) pk4024.result = true := by decide +kernel
theorem ok4024 : Done EdenMoment.prices 4024 := ⟨Bundle0503.v0,pk4024,check4024⟩

private noncomputable def pk4025 : Packet EdenMoment.prices 4025 Bundle0503.v1 :=
  witness% EdenMoment.prices 4025 Zone503.valid1 Bundle0503.v1
private theorem check4025 : test 4025 Bundle0503.v1 (EdenMoment.prices 4025) pk4025.result = true := by decide +kernel
theorem ok4025 : Done EdenMoment.prices 4025 := ⟨Bundle0503.v1,pk4025,check4025⟩

private noncomputable def pk4026 : Packet EdenMoment.prices 4026 Bundle0503.v2 :=
  witness% EdenMoment.prices 4026 Zone503.valid2 Bundle0503.v2
private theorem check4026 : test 4026 Bundle0503.v2 (EdenMoment.prices 4026) pk4026.result = true := by decide +kernel
theorem ok4026 : Done EdenMoment.prices 4026 := ⟨Bundle0503.v2,pk4026,check4026⟩

private noncomputable def pk4027 : Packet EdenMoment.prices 4027 Bundle0503.v3 :=
  witness% EdenMoment.prices 4027 Zone503.valid3 Bundle0503.v3
private theorem check4027 : test 4027 Bundle0503.v3 (EdenMoment.prices 4027) pk4027.result = true := by decide +kernel
theorem ok4027 : Done EdenMoment.prices 4027 := ⟨Bundle0503.v3,pk4027,check4027⟩
theorem ready : Complete prices 4024 4028 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4024) (EdenMoment.single ok4025)) (EdenMoment.merge (EdenMoment.single ok4026) (EdenMoment.single ok4027)))
end TiltSeg1006
#print axioms TiltSeg1006.ready
