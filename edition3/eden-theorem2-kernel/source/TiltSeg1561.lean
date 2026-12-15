import TiltDB
import TiltImport
import Zone0780
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1561

private noncomputable def pk6244 : Packet EdenMoment.prices 6244 Bundle0780.v4 :=
  witness% EdenMoment.prices 6244 Zone780.valid4 Bundle0780.v4
private theorem check6244 : test 6244 Bundle0780.v4 (EdenMoment.prices 6244) pk6244.result = true := by decide +kernel
theorem ok6244 : Done EdenMoment.prices 6244 := ⟨Bundle0780.v4,pk6244,check6244⟩

private noncomputable def pk6245 : Packet EdenMoment.prices 6245 Bundle0780.v5 :=
  witness% EdenMoment.prices 6245 Zone780.valid5 Bundle0780.v5
private theorem check6245 : test 6245 Bundle0780.v5 (EdenMoment.prices 6245) pk6245.result = true := by decide +kernel
theorem ok6245 : Done EdenMoment.prices 6245 := ⟨Bundle0780.v5,pk6245,check6245⟩

private noncomputable def pk6246 : Packet EdenMoment.prices 6246 Bundle0780.v6 :=
  witness% EdenMoment.prices 6246 Zone780.valid6 Bundle0780.v6
private theorem check6246 : test 6246 Bundle0780.v6 (EdenMoment.prices 6246) pk6246.result = true := by decide +kernel
theorem ok6246 : Done EdenMoment.prices 6246 := ⟨Bundle0780.v6,pk6246,check6246⟩

private noncomputable def pk6247 : Packet EdenMoment.prices 6247 Bundle0780.v7 :=
  witness% EdenMoment.prices 6247 Zone780.valid7 Bundle0780.v7
private theorem check6247 : test 6247 Bundle0780.v7 (EdenMoment.prices 6247) pk6247.result = true := by decide +kernel
theorem ok6247 : Done EdenMoment.prices 6247 := ⟨Bundle0780.v7,pk6247,check6247⟩
theorem ready : Complete prices 6244 6248 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6244) (EdenMoment.single ok6245)) (EdenMoment.merge (EdenMoment.single ok6246) (EdenMoment.single ok6247)))
end TiltSeg1561
#print axioms TiltSeg1561.ready
