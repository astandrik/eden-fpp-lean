import TiltDB
import TiltImport
import Zone0695
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1390

private noncomputable def pk5560 : Packet EdenMoment.prices 5560 Bundle0695.v0 :=
  witness% EdenMoment.prices 5560 Zone695.valid0 Bundle0695.v0
private theorem check5560 : test 5560 Bundle0695.v0 (EdenMoment.prices 5560) pk5560.result = true := by decide +kernel
theorem ok5560 : Done EdenMoment.prices 5560 := ⟨Bundle0695.v0,pk5560,check5560⟩

private noncomputable def pk5561 : Packet EdenMoment.prices 5561 Bundle0695.v1 :=
  witness% EdenMoment.prices 5561 Zone695.valid1 Bundle0695.v1
private theorem check5561 : test 5561 Bundle0695.v1 (EdenMoment.prices 5561) pk5561.result = true := by decide +kernel
theorem ok5561 : Done EdenMoment.prices 5561 := ⟨Bundle0695.v1,pk5561,check5561⟩

private noncomputable def pk5562 : Packet EdenMoment.prices 5562 Bundle0695.v2 :=
  witness% EdenMoment.prices 5562 Zone695.valid2 Bundle0695.v2
private theorem check5562 : test 5562 Bundle0695.v2 (EdenMoment.prices 5562) pk5562.result = true := by decide +kernel
theorem ok5562 : Done EdenMoment.prices 5562 := ⟨Bundle0695.v2,pk5562,check5562⟩

private noncomputable def pk5563 : Packet EdenMoment.prices 5563 Bundle0695.v3 :=
  witness% EdenMoment.prices 5563 Zone695.valid3 Bundle0695.v3
private theorem check5563 : test 5563 Bundle0695.v3 (EdenMoment.prices 5563) pk5563.result = true := by decide +kernel
theorem ok5563 : Done EdenMoment.prices 5563 := ⟨Bundle0695.v3,pk5563,check5563⟩
theorem ready : Complete prices 5560 5564 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5560) (EdenMoment.single ok5561)) (EdenMoment.merge (EdenMoment.single ok5562) (EdenMoment.single ok5563)))
end TiltSeg1390
#print axioms TiltSeg1390.ready
