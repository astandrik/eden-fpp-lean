import TiltDB
import TiltImport
import Zone0253
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0506

private noncomputable def pk2024 : Packet EdenMoment.prices 2024 Bundle0253.v0 :=
  witness% EdenMoment.prices 2024 Zone253.valid0 Bundle0253.v0
private theorem check2024 : test 2024 Bundle0253.v0 (EdenMoment.prices 2024) pk2024.result = true := by decide +kernel
theorem ok2024 : Done EdenMoment.prices 2024 := ⟨Bundle0253.v0,pk2024,check2024⟩

private noncomputable def pk2025 : Packet EdenMoment.prices 2025 Bundle0253.v1 :=
  witness% EdenMoment.prices 2025 Zone253.valid1 Bundle0253.v1
private theorem check2025 : test 2025 Bundle0253.v1 (EdenMoment.prices 2025) pk2025.result = true := by decide +kernel
theorem ok2025 : Done EdenMoment.prices 2025 := ⟨Bundle0253.v1,pk2025,check2025⟩

private noncomputable def pk2026 : Packet EdenMoment.prices 2026 Bundle0253.v2 :=
  witness% EdenMoment.prices 2026 Zone253.valid2 Bundle0253.v2
private theorem check2026 : test 2026 Bundle0253.v2 (EdenMoment.prices 2026) pk2026.result = true := by decide +kernel
theorem ok2026 : Done EdenMoment.prices 2026 := ⟨Bundle0253.v2,pk2026,check2026⟩

private noncomputable def pk2027 : Packet EdenMoment.prices 2027 Bundle0253.v3 :=
  witness% EdenMoment.prices 2027 Zone253.valid3 Bundle0253.v3
private theorem check2027 : test 2027 Bundle0253.v3 (EdenMoment.prices 2027) pk2027.result = true := by decide +kernel
theorem ok2027 : Done EdenMoment.prices 2027 := ⟨Bundle0253.v3,pk2027,check2027⟩
theorem ready : Complete prices 2024 2028 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2024) (EdenMoment.single ok2025)) (EdenMoment.merge (EdenMoment.single ok2026) (EdenMoment.single ok2027)))
end TiltSeg0506
#print axioms TiltSeg0506.ready
