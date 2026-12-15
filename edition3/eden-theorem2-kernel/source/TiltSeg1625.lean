import TiltDB
import TiltImport
import Zone0812
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1625

private noncomputable def pk6500 : Packet EdenMoment.prices 6500 Bundle0812.v4 :=
  witness% EdenMoment.prices 6500 Zone812.valid4 Bundle0812.v4
private theorem check6500 : test 6500 Bundle0812.v4 (EdenMoment.prices 6500) pk6500.result = true := by decide +kernel
theorem ok6500 : Done EdenMoment.prices 6500 := ⟨Bundle0812.v4,pk6500,check6500⟩

private noncomputable def pk6501 : Packet EdenMoment.prices 6501 Bundle0812.v5 :=
  witness% EdenMoment.prices 6501 Zone812.valid5 Bundle0812.v5
private theorem check6501 : test 6501 Bundle0812.v5 (EdenMoment.prices 6501) pk6501.result = true := by decide +kernel
theorem ok6501 : Done EdenMoment.prices 6501 := ⟨Bundle0812.v5,pk6501,check6501⟩

private noncomputable def pk6502 : Packet EdenMoment.prices 6502 Bundle0812.v6 :=
  witness% EdenMoment.prices 6502 Zone812.valid6 Bundle0812.v6
private theorem check6502 : test 6502 Bundle0812.v6 (EdenMoment.prices 6502) pk6502.result = true := by decide +kernel
theorem ok6502 : Done EdenMoment.prices 6502 := ⟨Bundle0812.v6,pk6502,check6502⟩

private noncomputable def pk6503 : Packet EdenMoment.prices 6503 Bundle0812.v7 :=
  witness% EdenMoment.prices 6503 Zone812.valid7 Bundle0812.v7
private theorem check6503 : test 6503 Bundle0812.v7 (EdenMoment.prices 6503) pk6503.result = true := by decide +kernel
theorem ok6503 : Done EdenMoment.prices 6503 := ⟨Bundle0812.v7,pk6503,check6503⟩
theorem ready : Complete prices 6500 6504 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6500) (EdenMoment.single ok6501)) (EdenMoment.merge (EdenMoment.single ok6502) (EdenMoment.single ok6503)))
end TiltSeg1625
#print axioms TiltSeg1625.ready
