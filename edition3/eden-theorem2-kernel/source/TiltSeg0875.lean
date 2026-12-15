import TiltDB
import TiltImport
import Zone0437
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0875

private noncomputable def pk3500 : Packet EdenMoment.prices 3500 Bundle0437.v4 :=
  witness% EdenMoment.prices 3500 Zone437.valid4 Bundle0437.v4
private theorem check3500 : test 3500 Bundle0437.v4 (EdenMoment.prices 3500) pk3500.result = true := by decide +kernel
theorem ok3500 : Done EdenMoment.prices 3500 := ⟨Bundle0437.v4,pk3500,check3500⟩

private noncomputable def pk3501 : Packet EdenMoment.prices 3501 Bundle0437.v5 :=
  witness% EdenMoment.prices 3501 Zone437.valid5 Bundle0437.v5
private theorem check3501 : test 3501 Bundle0437.v5 (EdenMoment.prices 3501) pk3501.result = true := by decide +kernel
theorem ok3501 : Done EdenMoment.prices 3501 := ⟨Bundle0437.v5,pk3501,check3501⟩

private noncomputable def pk3502 : Packet EdenMoment.prices 3502 Bundle0437.v6 :=
  witness% EdenMoment.prices 3502 Zone437.valid6 Bundle0437.v6
private theorem check3502 : test 3502 Bundle0437.v6 (EdenMoment.prices 3502) pk3502.result = true := by decide +kernel
theorem ok3502 : Done EdenMoment.prices 3502 := ⟨Bundle0437.v6,pk3502,check3502⟩

private noncomputable def pk3503 : Packet EdenMoment.prices 3503 Bundle0437.v7 :=
  witness% EdenMoment.prices 3503 Zone437.valid7 Bundle0437.v7
private theorem check3503 : test 3503 Bundle0437.v7 (EdenMoment.prices 3503) pk3503.result = true := by decide +kernel
theorem ok3503 : Done EdenMoment.prices 3503 := ⟨Bundle0437.v7,pk3503,check3503⟩
theorem ready : Complete prices 3500 3504 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3500) (EdenMoment.single ok3501)) (EdenMoment.merge (EdenMoment.single ok3502) (EdenMoment.single ok3503)))
end TiltSeg0875
#print axioms TiltSeg0875.ready
