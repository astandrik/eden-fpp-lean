import TiltDB
import TiltImport
import Zone0311
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0623

private noncomputable def pk2492 : Packet EdenMoment.prices 2492 Bundle0311.v4 :=
  witness% EdenMoment.prices 2492 Zone311.valid4 Bundle0311.v4
private theorem check2492 : test 2492 Bundle0311.v4 (EdenMoment.prices 2492) pk2492.result = true := by decide +kernel
theorem ok2492 : Done EdenMoment.prices 2492 := ⟨Bundle0311.v4,pk2492,check2492⟩

private noncomputable def pk2493 : Packet EdenMoment.prices 2493 Bundle0311.v5 :=
  witness% EdenMoment.prices 2493 Zone311.valid5 Bundle0311.v5
private theorem check2493 : test 2493 Bundle0311.v5 (EdenMoment.prices 2493) pk2493.result = true := by decide +kernel
theorem ok2493 : Done EdenMoment.prices 2493 := ⟨Bundle0311.v5,pk2493,check2493⟩

private noncomputable def pk2494 : Packet EdenMoment.prices 2494 Bundle0311.v6 :=
  witness% EdenMoment.prices 2494 Zone311.valid6 Bundle0311.v6
private theorem check2494 : test 2494 Bundle0311.v6 (EdenMoment.prices 2494) pk2494.result = true := by decide +kernel
theorem ok2494 : Done EdenMoment.prices 2494 := ⟨Bundle0311.v6,pk2494,check2494⟩

private noncomputable def pk2495 : Packet EdenMoment.prices 2495 Bundle0311.v7 :=
  witness% EdenMoment.prices 2495 Zone311.valid7 Bundle0311.v7
private theorem check2495 : test 2495 Bundle0311.v7 (EdenMoment.prices 2495) pk2495.result = true := by decide +kernel
theorem ok2495 : Done EdenMoment.prices 2495 := ⟨Bundle0311.v7,pk2495,check2495⟩
theorem ready : Complete prices 2492 2496 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2492) (EdenMoment.single ok2493)) (EdenMoment.merge (EdenMoment.single ok2494) (EdenMoment.single ok2495)))
end TiltSeg0623
#print axioms TiltSeg0623.ready
