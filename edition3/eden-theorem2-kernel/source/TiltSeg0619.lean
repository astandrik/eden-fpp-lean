import TiltDB
import TiltImport
import Zone0309
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0619

private noncomputable def pk2476 : Packet EdenMoment.prices 2476 Bundle0309.v4 :=
  witness% EdenMoment.prices 2476 Zone309.valid4 Bundle0309.v4
private theorem check2476 : test 2476 Bundle0309.v4 (EdenMoment.prices 2476) pk2476.result = true := by decide +kernel
theorem ok2476 : Done EdenMoment.prices 2476 := ⟨Bundle0309.v4,pk2476,check2476⟩

private noncomputable def pk2477 : Packet EdenMoment.prices 2477 Bundle0309.v5 :=
  witness% EdenMoment.prices 2477 Zone309.valid5 Bundle0309.v5
private theorem check2477 : test 2477 Bundle0309.v5 (EdenMoment.prices 2477) pk2477.result = true := by decide +kernel
theorem ok2477 : Done EdenMoment.prices 2477 := ⟨Bundle0309.v5,pk2477,check2477⟩

private noncomputable def pk2478 : Packet EdenMoment.prices 2478 Bundle0309.v6 :=
  witness% EdenMoment.prices 2478 Zone309.valid6 Bundle0309.v6
private theorem check2478 : test 2478 Bundle0309.v6 (EdenMoment.prices 2478) pk2478.result = true := by decide +kernel
theorem ok2478 : Done EdenMoment.prices 2478 := ⟨Bundle0309.v6,pk2478,check2478⟩

private noncomputable def pk2479 : Packet EdenMoment.prices 2479 Bundle0309.v7 :=
  witness% EdenMoment.prices 2479 Zone309.valid7 Bundle0309.v7
private theorem check2479 : test 2479 Bundle0309.v7 (EdenMoment.prices 2479) pk2479.result = true := by decide +kernel
theorem ok2479 : Done EdenMoment.prices 2479 := ⟨Bundle0309.v7,pk2479,check2479⟩
theorem ready : Complete prices 2476 2480 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2476) (EdenMoment.single ok2477)) (EdenMoment.merge (EdenMoment.single ok2478) (EdenMoment.single ok2479)))
end TiltSeg0619
#print axioms TiltSeg0619.ready
