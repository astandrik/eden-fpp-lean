import TiltDB
import TiltImport
import Zone0753
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1506

private noncomputable def pk6024 : Packet EdenMoment.prices 6024 Bundle0753.v0 :=
  witness% EdenMoment.prices 6024 Zone753.valid0 Bundle0753.v0
private theorem check6024 : test 6024 Bundle0753.v0 (EdenMoment.prices 6024) pk6024.result = true := by decide +kernel
theorem ok6024 : Done EdenMoment.prices 6024 := ⟨Bundle0753.v0,pk6024,check6024⟩

private noncomputable def pk6025 : Packet EdenMoment.prices 6025 Bundle0753.v1 :=
  witness% EdenMoment.prices 6025 Zone753.valid1 Bundle0753.v1
private theorem check6025 : test 6025 Bundle0753.v1 (EdenMoment.prices 6025) pk6025.result = true := by decide +kernel
theorem ok6025 : Done EdenMoment.prices 6025 := ⟨Bundle0753.v1,pk6025,check6025⟩

private noncomputable def pk6026 : Packet EdenMoment.prices 6026 Bundle0753.v2 :=
  witness% EdenMoment.prices 6026 Zone753.valid2 Bundle0753.v2
private theorem check6026 : test 6026 Bundle0753.v2 (EdenMoment.prices 6026) pk6026.result = true := by decide +kernel
theorem ok6026 : Done EdenMoment.prices 6026 := ⟨Bundle0753.v2,pk6026,check6026⟩

private noncomputable def pk6027 : Packet EdenMoment.prices 6027 Bundle0753.v3 :=
  witness% EdenMoment.prices 6027 Zone753.valid3 Bundle0753.v3
private theorem check6027 : test 6027 Bundle0753.v3 (EdenMoment.prices 6027) pk6027.result = true := by decide +kernel
theorem ok6027 : Done EdenMoment.prices 6027 := ⟨Bundle0753.v3,pk6027,check6027⟩
theorem ready : Complete prices 6024 6028 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6024) (EdenMoment.single ok6025)) (EdenMoment.merge (EdenMoment.single ok6026) (EdenMoment.single ok6027)))
end TiltSeg1506
#print axioms TiltSeg1506.ready
