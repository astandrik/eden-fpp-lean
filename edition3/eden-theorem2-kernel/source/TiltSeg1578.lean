import TiltDB
import TiltImport
import Zone0789
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1578

private noncomputable def pk6312 : Packet EdenMoment.prices 6312 Bundle0789.v0 :=
  witness% EdenMoment.prices 6312 Zone789.valid0 Bundle0789.v0
private theorem check6312 : test 6312 Bundle0789.v0 (EdenMoment.prices 6312) pk6312.result = true := by decide +kernel
theorem ok6312 : Done EdenMoment.prices 6312 := ⟨Bundle0789.v0,pk6312,check6312⟩

private noncomputable def pk6313 : Packet EdenMoment.prices 6313 Bundle0789.v1 :=
  witness% EdenMoment.prices 6313 Zone789.valid1 Bundle0789.v1
private theorem check6313 : test 6313 Bundle0789.v1 (EdenMoment.prices 6313) pk6313.result = true := by decide +kernel
theorem ok6313 : Done EdenMoment.prices 6313 := ⟨Bundle0789.v1,pk6313,check6313⟩

private noncomputable def pk6314 : Packet EdenMoment.prices 6314 Bundle0789.v2 :=
  witness% EdenMoment.prices 6314 Zone789.valid2 Bundle0789.v2
private theorem check6314 : test 6314 Bundle0789.v2 (EdenMoment.prices 6314) pk6314.result = true := by decide +kernel
theorem ok6314 : Done EdenMoment.prices 6314 := ⟨Bundle0789.v2,pk6314,check6314⟩

private noncomputable def pk6315 : Packet EdenMoment.prices 6315 Bundle0789.v3 :=
  witness% EdenMoment.prices 6315 Zone789.valid3 Bundle0789.v3
private theorem check6315 : test 6315 Bundle0789.v3 (EdenMoment.prices 6315) pk6315.result = true := by decide +kernel
theorem ok6315 : Done EdenMoment.prices 6315 := ⟨Bundle0789.v3,pk6315,check6315⟩
theorem ready : Complete prices 6312 6316 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6312) (EdenMoment.single ok6313)) (EdenMoment.merge (EdenMoment.single ok6314) (EdenMoment.single ok6315)))
end TiltSeg1578
#print axioms TiltSeg1578.ready
