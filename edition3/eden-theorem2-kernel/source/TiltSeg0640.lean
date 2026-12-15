import TiltDB
import TiltImport
import Zone0320
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0640

private noncomputable def pk2560 : Packet EdenMoment.prices 2560 Bundle0320.v0 :=
  witness% EdenMoment.prices 2560 Zone320.valid0 Bundle0320.v0
private theorem check2560 : test 2560 Bundle0320.v0 (EdenMoment.prices 2560) pk2560.result = true := by decide +kernel
theorem ok2560 : Done EdenMoment.prices 2560 := ⟨Bundle0320.v0,pk2560,check2560⟩

private noncomputable def pk2561 : Packet EdenMoment.prices 2561 Bundle0320.v1 :=
  witness% EdenMoment.prices 2561 Zone320.valid1 Bundle0320.v1
private theorem check2561 : test 2561 Bundle0320.v1 (EdenMoment.prices 2561) pk2561.result = true := by decide +kernel
theorem ok2561 : Done EdenMoment.prices 2561 := ⟨Bundle0320.v1,pk2561,check2561⟩

private noncomputable def pk2562 : Packet EdenMoment.prices 2562 Bundle0320.v2 :=
  witness% EdenMoment.prices 2562 Zone320.valid2 Bundle0320.v2
private theorem check2562 : test 2562 Bundle0320.v2 (EdenMoment.prices 2562) pk2562.result = true := by decide +kernel
theorem ok2562 : Done EdenMoment.prices 2562 := ⟨Bundle0320.v2,pk2562,check2562⟩

private noncomputable def pk2563 : Packet EdenMoment.prices 2563 Bundle0320.v3 :=
  witness% EdenMoment.prices 2563 Zone320.valid3 Bundle0320.v3
private theorem check2563 : test 2563 Bundle0320.v3 (EdenMoment.prices 2563) pk2563.result = true := by decide +kernel
theorem ok2563 : Done EdenMoment.prices 2563 := ⟨Bundle0320.v3,pk2563,check2563⟩
theorem ready : Complete prices 2560 2564 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2560) (EdenMoment.single ok2561)) (EdenMoment.merge (EdenMoment.single ok2562) (EdenMoment.single ok2563)))
end TiltSeg0640
#print axioms TiltSeg0640.ready
