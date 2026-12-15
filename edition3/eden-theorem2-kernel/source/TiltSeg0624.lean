import TiltDB
import TiltImport
import Zone0312
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0624

private noncomputable def pk2496 : Packet EdenMoment.prices 2496 Bundle0312.v0 :=
  witness% EdenMoment.prices 2496 Zone312.valid0 Bundle0312.v0
private theorem check2496 : test 2496 Bundle0312.v0 (EdenMoment.prices 2496) pk2496.result = true := by decide +kernel
theorem ok2496 : Done EdenMoment.prices 2496 := ⟨Bundle0312.v0,pk2496,check2496⟩

private noncomputable def pk2497 : Packet EdenMoment.prices 2497 Bundle0312.v1 :=
  witness% EdenMoment.prices 2497 Zone312.valid1 Bundle0312.v1
private theorem check2497 : test 2497 Bundle0312.v1 (EdenMoment.prices 2497) pk2497.result = true := by decide +kernel
theorem ok2497 : Done EdenMoment.prices 2497 := ⟨Bundle0312.v1,pk2497,check2497⟩

private noncomputable def pk2498 : Packet EdenMoment.prices 2498 Bundle0312.v2 :=
  witness% EdenMoment.prices 2498 Zone312.valid2 Bundle0312.v2
private theorem check2498 : test 2498 Bundle0312.v2 (EdenMoment.prices 2498) pk2498.result = true := by decide +kernel
theorem ok2498 : Done EdenMoment.prices 2498 := ⟨Bundle0312.v2,pk2498,check2498⟩

private noncomputable def pk2499 : Packet EdenMoment.prices 2499 Bundle0312.v3 :=
  witness% EdenMoment.prices 2499 Zone312.valid3 Bundle0312.v3
private theorem check2499 : test 2499 Bundle0312.v3 (EdenMoment.prices 2499) pk2499.result = true := by decide +kernel
theorem ok2499 : Done EdenMoment.prices 2499 := ⟨Bundle0312.v3,pk2499,check2499⟩
theorem ready : Complete prices 2496 2500 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2496) (EdenMoment.single ok2497)) (EdenMoment.merge (EdenMoment.single ok2498) (EdenMoment.single ok2499)))
end TiltSeg0624
#print axioms TiltSeg0624.ready
