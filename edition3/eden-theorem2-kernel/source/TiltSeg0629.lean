import TiltDB
import TiltImport
import Zone0314
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0629

private noncomputable def pk2516 : Packet EdenMoment.prices 2516 Bundle0314.v4 :=
  witness% EdenMoment.prices 2516 Zone314.valid4 Bundle0314.v4
private theorem check2516 : test 2516 Bundle0314.v4 (EdenMoment.prices 2516) pk2516.result = true := by decide +kernel
theorem ok2516 : Done EdenMoment.prices 2516 := ⟨Bundle0314.v4,pk2516,check2516⟩

private noncomputable def pk2517 : Packet EdenMoment.prices 2517 Bundle0314.v5 :=
  witness% EdenMoment.prices 2517 Zone314.valid5 Bundle0314.v5
private theorem check2517 : test 2517 Bundle0314.v5 (EdenMoment.prices 2517) pk2517.result = true := by decide +kernel
theorem ok2517 : Done EdenMoment.prices 2517 := ⟨Bundle0314.v5,pk2517,check2517⟩

private noncomputable def pk2518 : Packet EdenMoment.prices 2518 Bundle0314.v6 :=
  witness% EdenMoment.prices 2518 Zone314.valid6 Bundle0314.v6
private theorem check2518 : test 2518 Bundle0314.v6 (EdenMoment.prices 2518) pk2518.result = true := by decide +kernel
theorem ok2518 : Done EdenMoment.prices 2518 := ⟨Bundle0314.v6,pk2518,check2518⟩

private noncomputable def pk2519 : Packet EdenMoment.prices 2519 Bundle0314.v7 :=
  witness% EdenMoment.prices 2519 Zone314.valid7 Bundle0314.v7
private theorem check2519 : test 2519 Bundle0314.v7 (EdenMoment.prices 2519) pk2519.result = true := by decide +kernel
theorem ok2519 : Done EdenMoment.prices 2519 := ⟨Bundle0314.v7,pk2519,check2519⟩
theorem ready : Complete prices 2516 2520 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2516) (EdenMoment.single ok2517)) (EdenMoment.merge (EdenMoment.single ok2518) (EdenMoment.single ok2519)))
end TiltSeg0629
#print axioms TiltSeg0629.ready
