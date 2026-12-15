import TiltDB
import TiltImport
import Zone0307
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0615

private noncomputable def pk2460 : Packet EdenMoment.prices 2460 Bundle0307.v4 :=
  witness% EdenMoment.prices 2460 Zone307.valid4 Bundle0307.v4
private theorem check2460 : test 2460 Bundle0307.v4 (EdenMoment.prices 2460) pk2460.result = true := by decide +kernel
theorem ok2460 : Done EdenMoment.prices 2460 := ⟨Bundle0307.v4,pk2460,check2460⟩

private noncomputable def pk2461 : Packet EdenMoment.prices 2461 Bundle0307.v5 :=
  witness% EdenMoment.prices 2461 Zone307.valid5 Bundle0307.v5
private theorem check2461 : test 2461 Bundle0307.v5 (EdenMoment.prices 2461) pk2461.result = true := by decide +kernel
theorem ok2461 : Done EdenMoment.prices 2461 := ⟨Bundle0307.v5,pk2461,check2461⟩

private noncomputable def pk2462 : Packet EdenMoment.prices 2462 Bundle0307.v6 :=
  witness% EdenMoment.prices 2462 Zone307.valid6 Bundle0307.v6
private theorem check2462 : test 2462 Bundle0307.v6 (EdenMoment.prices 2462) pk2462.result = true := by decide +kernel
theorem ok2462 : Done EdenMoment.prices 2462 := ⟨Bundle0307.v6,pk2462,check2462⟩

private noncomputable def pk2463 : Packet EdenMoment.prices 2463 Bundle0307.v7 :=
  witness% EdenMoment.prices 2463 Zone307.valid7 Bundle0307.v7
private theorem check2463 : test 2463 Bundle0307.v7 (EdenMoment.prices 2463) pk2463.result = true := by decide +kernel
theorem ok2463 : Done EdenMoment.prices 2463 := ⟨Bundle0307.v7,pk2463,check2463⟩
theorem ready : Complete prices 2460 2464 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2460) (EdenMoment.single ok2461)) (EdenMoment.merge (EdenMoment.single ok2462) (EdenMoment.single ok2463)))
end TiltSeg0615
#print axioms TiltSeg0615.ready
