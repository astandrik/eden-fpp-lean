import TiltDB
import TiltImport
import Zone0687
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1375

private noncomputable def pk5500 : Packet EdenMoment.prices 5500 Bundle0687.v4 :=
  witness% EdenMoment.prices 5500 Zone687.valid4 Bundle0687.v4
private theorem check5500 : test 5500 Bundle0687.v4 (EdenMoment.prices 5500) pk5500.result = true := by decide +kernel
theorem ok5500 : Done EdenMoment.prices 5500 := ⟨Bundle0687.v4,pk5500,check5500⟩

private noncomputable def pk5501 : Packet EdenMoment.prices 5501 Bundle0687.v5 :=
  witness% EdenMoment.prices 5501 Zone687.valid5 Bundle0687.v5
private theorem check5501 : test 5501 Bundle0687.v5 (EdenMoment.prices 5501) pk5501.result = true := by decide +kernel
theorem ok5501 : Done EdenMoment.prices 5501 := ⟨Bundle0687.v5,pk5501,check5501⟩

private noncomputable def pk5502 : Packet EdenMoment.prices 5502 Bundle0687.v6 :=
  witness% EdenMoment.prices 5502 Zone687.valid6 Bundle0687.v6
private theorem check5502 : test 5502 Bundle0687.v6 (EdenMoment.prices 5502) pk5502.result = true := by decide +kernel
theorem ok5502 : Done EdenMoment.prices 5502 := ⟨Bundle0687.v6,pk5502,check5502⟩

private noncomputable def pk5503 : Packet EdenMoment.prices 5503 Bundle0687.v7 :=
  witness% EdenMoment.prices 5503 Zone687.valid7 Bundle0687.v7
private theorem check5503 : test 5503 Bundle0687.v7 (EdenMoment.prices 5503) pk5503.result = true := by decide +kernel
theorem ok5503 : Done EdenMoment.prices 5503 := ⟨Bundle0687.v7,pk5503,check5503⟩
theorem ready : Complete prices 5500 5504 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5500) (EdenMoment.single ok5501)) (EdenMoment.merge (EdenMoment.single ok5502) (EdenMoment.single ok5503)))
end TiltSeg1375
#print axioms TiltSeg1375.ready
