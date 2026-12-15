import TiltDB
import TiltImport
import Zone0317
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0634

private noncomputable def pk2536 : Packet EdenMoment.prices 2536 Bundle0317.v0 :=
  witness% EdenMoment.prices 2536 Zone317.valid0 Bundle0317.v0
private theorem check2536 : test 2536 Bundle0317.v0 (EdenMoment.prices 2536) pk2536.result = true := by decide +kernel
theorem ok2536 : Done EdenMoment.prices 2536 := ⟨Bundle0317.v0,pk2536,check2536⟩

private noncomputable def pk2537 : Packet EdenMoment.prices 2537 Bundle0317.v1 :=
  witness% EdenMoment.prices 2537 Zone317.valid1 Bundle0317.v1
private theorem check2537 : test 2537 Bundle0317.v1 (EdenMoment.prices 2537) pk2537.result = true := by decide +kernel
theorem ok2537 : Done EdenMoment.prices 2537 := ⟨Bundle0317.v1,pk2537,check2537⟩

private noncomputable def pk2538 : Packet EdenMoment.prices 2538 Bundle0317.v2 :=
  witness% EdenMoment.prices 2538 Zone317.valid2 Bundle0317.v2
private theorem check2538 : test 2538 Bundle0317.v2 (EdenMoment.prices 2538) pk2538.result = true := by decide +kernel
theorem ok2538 : Done EdenMoment.prices 2538 := ⟨Bundle0317.v2,pk2538,check2538⟩

private noncomputable def pk2539 : Packet EdenMoment.prices 2539 Bundle0317.v3 :=
  witness% EdenMoment.prices 2539 Zone317.valid3 Bundle0317.v3
private theorem check2539 : test 2539 Bundle0317.v3 (EdenMoment.prices 2539) pk2539.result = true := by decide +kernel
theorem ok2539 : Done EdenMoment.prices 2539 := ⟨Bundle0317.v3,pk2539,check2539⟩
theorem ready : Complete prices 2536 2540 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2536) (EdenMoment.single ok2537)) (EdenMoment.merge (EdenMoment.single ok2538) (EdenMoment.single ok2539)))
end TiltSeg0634
#print axioms TiltSeg0634.ready
