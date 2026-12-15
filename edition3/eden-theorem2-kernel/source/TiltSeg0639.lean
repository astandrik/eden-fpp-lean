import TiltDB
import TiltImport
import Zone0319
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0639

private noncomputable def pk2556 : Packet EdenMoment.prices 2556 Bundle0319.v4 :=
  witness% EdenMoment.prices 2556 Zone319.valid4 Bundle0319.v4
private theorem check2556 : test 2556 Bundle0319.v4 (EdenMoment.prices 2556) pk2556.result = true := by decide +kernel
theorem ok2556 : Done EdenMoment.prices 2556 := ⟨Bundle0319.v4,pk2556,check2556⟩

private noncomputable def pk2557 : Packet EdenMoment.prices 2557 Bundle0319.v5 :=
  witness% EdenMoment.prices 2557 Zone319.valid5 Bundle0319.v5
private theorem check2557 : test 2557 Bundle0319.v5 (EdenMoment.prices 2557) pk2557.result = true := by decide +kernel
theorem ok2557 : Done EdenMoment.prices 2557 := ⟨Bundle0319.v5,pk2557,check2557⟩

private noncomputable def pk2558 : Packet EdenMoment.prices 2558 Bundle0319.v6 :=
  witness% EdenMoment.prices 2558 Zone319.valid6 Bundle0319.v6
private theorem check2558 : test 2558 Bundle0319.v6 (EdenMoment.prices 2558) pk2558.result = true := by decide +kernel
theorem ok2558 : Done EdenMoment.prices 2558 := ⟨Bundle0319.v6,pk2558,check2558⟩

private noncomputable def pk2559 : Packet EdenMoment.prices 2559 Bundle0319.v7 :=
  witness% EdenMoment.prices 2559 Zone319.valid7 Bundle0319.v7
private theorem check2559 : test 2559 Bundle0319.v7 (EdenMoment.prices 2559) pk2559.result = true := by decide +kernel
theorem ok2559 : Done EdenMoment.prices 2559 := ⟨Bundle0319.v7,pk2559,check2559⟩
theorem ready : Complete prices 2556 2560 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2556) (EdenMoment.single ok2557)) (EdenMoment.merge (EdenMoment.single ok2558) (EdenMoment.single ok2559)))
end TiltSeg0639
#print axioms TiltSeg0639.ready
