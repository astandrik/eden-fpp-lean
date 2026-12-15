import TiltDB
import TiltImport
import Zone0312
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0625

private noncomputable def pk2500 : Packet EdenMoment.prices 2500 Bundle0312.v4 :=
  witness% EdenMoment.prices 2500 Zone312.valid4 Bundle0312.v4
private theorem check2500 : test 2500 Bundle0312.v4 (EdenMoment.prices 2500) pk2500.result = true := by decide +kernel
theorem ok2500 : Done EdenMoment.prices 2500 := ⟨Bundle0312.v4,pk2500,check2500⟩

private noncomputable def pk2501 : Packet EdenMoment.prices 2501 Bundle0312.v5 :=
  witness% EdenMoment.prices 2501 Zone312.valid5 Bundle0312.v5
private theorem check2501 : test 2501 Bundle0312.v5 (EdenMoment.prices 2501) pk2501.result = true := by decide +kernel
theorem ok2501 : Done EdenMoment.prices 2501 := ⟨Bundle0312.v5,pk2501,check2501⟩

private noncomputable def pk2502 : Packet EdenMoment.prices 2502 Bundle0312.v6 :=
  witness% EdenMoment.prices 2502 Zone312.valid6 Bundle0312.v6
private theorem check2502 : test 2502 Bundle0312.v6 (EdenMoment.prices 2502) pk2502.result = true := by decide +kernel
theorem ok2502 : Done EdenMoment.prices 2502 := ⟨Bundle0312.v6,pk2502,check2502⟩

private noncomputable def pk2503 : Packet EdenMoment.prices 2503 Bundle0312.v7 :=
  witness% EdenMoment.prices 2503 Zone312.valid7 Bundle0312.v7
private theorem check2503 : test 2503 Bundle0312.v7 (EdenMoment.prices 2503) pk2503.result = true := by decide +kernel
theorem ok2503 : Done EdenMoment.prices 2503 := ⟨Bundle0312.v7,pk2503,check2503⟩
theorem ready : Complete prices 2500 2504 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2500) (EdenMoment.single ok2501)) (EdenMoment.merge (EdenMoment.single ok2502) (EdenMoment.single ok2503)))
end TiltSeg0625
#print axioms TiltSeg0625.ready
