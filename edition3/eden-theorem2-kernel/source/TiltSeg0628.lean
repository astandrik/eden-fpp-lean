import TiltDB
import TiltImport
import Zone0314
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0628

private noncomputable def pk2512 : Packet EdenMoment.prices 2512 Bundle0314.v0 :=
  witness% EdenMoment.prices 2512 Zone314.valid0 Bundle0314.v0
private theorem check2512 : test 2512 Bundle0314.v0 (EdenMoment.prices 2512) pk2512.result = true := by decide +kernel
theorem ok2512 : Done EdenMoment.prices 2512 := ⟨Bundle0314.v0,pk2512,check2512⟩

private noncomputable def pk2513 : Packet EdenMoment.prices 2513 Bundle0314.v1 :=
  witness% EdenMoment.prices 2513 Zone314.valid1 Bundle0314.v1
private theorem check2513 : test 2513 Bundle0314.v1 (EdenMoment.prices 2513) pk2513.result = true := by decide +kernel
theorem ok2513 : Done EdenMoment.prices 2513 := ⟨Bundle0314.v1,pk2513,check2513⟩

private noncomputable def pk2514 : Packet EdenMoment.prices 2514 Bundle0314.v2 :=
  witness% EdenMoment.prices 2514 Zone314.valid2 Bundle0314.v2
private theorem check2514 : test 2514 Bundle0314.v2 (EdenMoment.prices 2514) pk2514.result = true := by decide +kernel
theorem ok2514 : Done EdenMoment.prices 2514 := ⟨Bundle0314.v2,pk2514,check2514⟩

private noncomputable def pk2515 : Packet EdenMoment.prices 2515 Bundle0314.v3 :=
  witness% EdenMoment.prices 2515 Zone314.valid3 Bundle0314.v3
private theorem check2515 : test 2515 Bundle0314.v3 (EdenMoment.prices 2515) pk2515.result = true := by decide +kernel
theorem ok2515 : Done EdenMoment.prices 2515 := ⟨Bundle0314.v3,pk2515,check2515⟩
theorem ready : Complete prices 2512 2516 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2512) (EdenMoment.single ok2513)) (EdenMoment.merge (EdenMoment.single ok2514) (EdenMoment.single ok2515)))
end TiltSeg0628
#print axioms TiltSeg0628.ready
