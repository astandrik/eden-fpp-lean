import TiltDB
import TiltImport
import Zone0378
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0756

private noncomputable def pk3024 : Packet EdenMoment.prices 3024 Bundle0378.v0 :=
  witness% EdenMoment.prices 3024 Zone378.valid0 Bundle0378.v0
private theorem check3024 : test 3024 Bundle0378.v0 (EdenMoment.prices 3024) pk3024.result = true := by decide +kernel
theorem ok3024 : Done EdenMoment.prices 3024 := ⟨Bundle0378.v0,pk3024,check3024⟩

private noncomputable def pk3025 : Packet EdenMoment.prices 3025 Bundle0378.v1 :=
  witness% EdenMoment.prices 3025 Zone378.valid1 Bundle0378.v1
private theorem check3025 : test 3025 Bundle0378.v1 (EdenMoment.prices 3025) pk3025.result = true := by decide +kernel
theorem ok3025 : Done EdenMoment.prices 3025 := ⟨Bundle0378.v1,pk3025,check3025⟩

private noncomputable def pk3026 : Packet EdenMoment.prices 3026 Bundle0378.v2 :=
  witness% EdenMoment.prices 3026 Zone378.valid2 Bundle0378.v2
private theorem check3026 : test 3026 Bundle0378.v2 (EdenMoment.prices 3026) pk3026.result = true := by decide +kernel
theorem ok3026 : Done EdenMoment.prices 3026 := ⟨Bundle0378.v2,pk3026,check3026⟩

private noncomputable def pk3027 : Packet EdenMoment.prices 3027 Bundle0378.v3 :=
  witness% EdenMoment.prices 3027 Zone378.valid3 Bundle0378.v3
private theorem check3027 : test 3027 Bundle0378.v3 (EdenMoment.prices 3027) pk3027.result = true := by decide +kernel
theorem ok3027 : Done EdenMoment.prices 3027 := ⟨Bundle0378.v3,pk3027,check3027⟩
theorem ready : Complete prices 3024 3028 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3024) (EdenMoment.single ok3025)) (EdenMoment.merge (EdenMoment.single ok3026) (EdenMoment.single ok3027)))
end TiltSeg0756
#print axioms TiltSeg0756.ready
