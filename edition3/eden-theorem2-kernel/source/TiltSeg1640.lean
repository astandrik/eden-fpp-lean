import TiltDB
import TiltImport
import Zone0820
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1640

private noncomputable def pk6560 : Packet EdenMoment.prices 6560 Bundle0820.v0 :=
  witness% EdenMoment.prices 6560 Zone820.valid0 Bundle0820.v0
private theorem check6560 : test 6560 Bundle0820.v0 (EdenMoment.prices 6560) pk6560.result = true := by decide +kernel
theorem ok6560 : Done EdenMoment.prices 6560 := ⟨Bundle0820.v0,pk6560,check6560⟩

private noncomputable def pk6561 : Packet EdenMoment.prices 6561 Bundle0820.v1 :=
  witness% EdenMoment.prices 6561 Zone820.valid1 Bundle0820.v1
private theorem check6561 : test 6561 Bundle0820.v1 (EdenMoment.prices 6561) pk6561.result = true := by decide +kernel
theorem ok6561 : Done EdenMoment.prices 6561 := ⟨Bundle0820.v1,pk6561,check6561⟩

private noncomputable def pk6562 : Packet EdenMoment.prices 6562 Bundle0820.v2 :=
  witness% EdenMoment.prices 6562 Zone820.valid2 Bundle0820.v2
private theorem check6562 : test 6562 Bundle0820.v2 (EdenMoment.prices 6562) pk6562.result = true := by decide +kernel
theorem ok6562 : Done EdenMoment.prices 6562 := ⟨Bundle0820.v2,pk6562,check6562⟩

private noncomputable def pk6563 : Packet EdenMoment.prices 6563 Bundle0820.v3 :=
  witness% EdenMoment.prices 6563 Zone820.valid3 Bundle0820.v3
private theorem check6563 : test 6563 Bundle0820.v3 (EdenMoment.prices 6563) pk6563.result = true := by decide +kernel
theorem ok6563 : Done EdenMoment.prices 6563 := ⟨Bundle0820.v3,pk6563,check6563⟩
theorem ready : Complete prices 6560 6564 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6560) (EdenMoment.single ok6561)) (EdenMoment.merge (EdenMoment.single ok6562) (EdenMoment.single ok6563)))
end TiltSeg1640
#print axioms TiltSeg1640.ready
