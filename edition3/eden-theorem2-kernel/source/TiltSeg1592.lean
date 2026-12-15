import TiltDB
import TiltImport
import Zone0796
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1592

private noncomputable def pk6368 : Packet EdenMoment.prices 6368 Bundle0796.v0 :=
  witness% EdenMoment.prices 6368 Zone796.valid0 Bundle0796.v0
private theorem check6368 : test 6368 Bundle0796.v0 (EdenMoment.prices 6368) pk6368.result = true := by decide +kernel
theorem ok6368 : Done EdenMoment.prices 6368 := ⟨Bundle0796.v0,pk6368,check6368⟩

private noncomputable def pk6369 : Packet EdenMoment.prices 6369 Bundle0796.v1 :=
  witness% EdenMoment.prices 6369 Zone796.valid1 Bundle0796.v1
private theorem check6369 : test 6369 Bundle0796.v1 (EdenMoment.prices 6369) pk6369.result = true := by decide +kernel
theorem ok6369 : Done EdenMoment.prices 6369 := ⟨Bundle0796.v1,pk6369,check6369⟩

private noncomputable def pk6370 : Packet EdenMoment.prices 6370 Bundle0796.v2 :=
  witness% EdenMoment.prices 6370 Zone796.valid2 Bundle0796.v2
private theorem check6370 : test 6370 Bundle0796.v2 (EdenMoment.prices 6370) pk6370.result = true := by decide +kernel
theorem ok6370 : Done EdenMoment.prices 6370 := ⟨Bundle0796.v2,pk6370,check6370⟩

private noncomputable def pk6371 : Packet EdenMoment.prices 6371 Bundle0796.v3 :=
  witness% EdenMoment.prices 6371 Zone796.valid3 Bundle0796.v3
private theorem check6371 : test 6371 Bundle0796.v3 (EdenMoment.prices 6371) pk6371.result = true := by decide +kernel
theorem ok6371 : Done EdenMoment.prices 6371 := ⟨Bundle0796.v3,pk6371,check6371⟩
theorem ready : Complete prices 6368 6372 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6368) (EdenMoment.single ok6369)) (EdenMoment.merge (EdenMoment.single ok6370) (EdenMoment.single ok6371)))
end TiltSeg1592
#print axioms TiltSeg1592.ready
