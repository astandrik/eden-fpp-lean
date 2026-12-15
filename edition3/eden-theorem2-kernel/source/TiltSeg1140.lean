import TiltDB
import TiltImport
import Zone0570
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1140

private noncomputable def pk4560 : Packet EdenMoment.prices 4560 Bundle0570.v0 :=
  witness% EdenMoment.prices 4560 Zone570.valid0 Bundle0570.v0
private theorem check4560 : test 4560 Bundle0570.v0 (EdenMoment.prices 4560) pk4560.result = true := by decide +kernel
theorem ok4560 : Done EdenMoment.prices 4560 := ⟨Bundle0570.v0,pk4560,check4560⟩

private noncomputable def pk4561 : Packet EdenMoment.prices 4561 Bundle0570.v1 :=
  witness% EdenMoment.prices 4561 Zone570.valid1 Bundle0570.v1
private theorem check4561 : test 4561 Bundle0570.v1 (EdenMoment.prices 4561) pk4561.result = true := by decide +kernel
theorem ok4561 : Done EdenMoment.prices 4561 := ⟨Bundle0570.v1,pk4561,check4561⟩

private noncomputable def pk4562 : Packet EdenMoment.prices 4562 Bundle0570.v2 :=
  witness% EdenMoment.prices 4562 Zone570.valid2 Bundle0570.v2
private theorem check4562 : test 4562 Bundle0570.v2 (EdenMoment.prices 4562) pk4562.result = true := by decide +kernel
theorem ok4562 : Done EdenMoment.prices 4562 := ⟨Bundle0570.v2,pk4562,check4562⟩

private noncomputable def pk4563 : Packet EdenMoment.prices 4563 Bundle0570.v3 :=
  witness% EdenMoment.prices 4563 Zone570.valid3 Bundle0570.v3
private theorem check4563 : test 4563 Bundle0570.v3 (EdenMoment.prices 4563) pk4563.result = true := by decide +kernel
theorem ok4563 : Done EdenMoment.prices 4563 := ⟨Bundle0570.v3,pk4563,check4563⟩
theorem ready : Complete prices 4560 4564 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4560) (EdenMoment.single ok4561)) (EdenMoment.merge (EdenMoment.single ok4562) (EdenMoment.single ok4563)))
end TiltSeg1140
#print axioms TiltSeg1140.ready
