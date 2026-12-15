import TiltDB
import TiltImport
import Zone0336
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0672

private noncomputable def pk2688 : Packet EdenMoment.prices 2688 Bundle0336.v0 :=
  witness% EdenMoment.prices 2688 Zone336.valid0 Bundle0336.v0
private theorem check2688 : test 2688 Bundle0336.v0 (EdenMoment.prices 2688) pk2688.result = true := by decide +kernel
theorem ok2688 : Done EdenMoment.prices 2688 := ⟨Bundle0336.v0,pk2688,check2688⟩

private noncomputable def pk2689 : Packet EdenMoment.prices 2689 Bundle0336.v1 :=
  witness% EdenMoment.prices 2689 Zone336.valid1 Bundle0336.v1
private theorem check2689 : test 2689 Bundle0336.v1 (EdenMoment.prices 2689) pk2689.result = true := by decide +kernel
theorem ok2689 : Done EdenMoment.prices 2689 := ⟨Bundle0336.v1,pk2689,check2689⟩

private noncomputable def pk2690 : Packet EdenMoment.prices 2690 Bundle0336.v2 :=
  witness% EdenMoment.prices 2690 Zone336.valid2 Bundle0336.v2
private theorem check2690 : test 2690 Bundle0336.v2 (EdenMoment.prices 2690) pk2690.result = true := by decide +kernel
theorem ok2690 : Done EdenMoment.prices 2690 := ⟨Bundle0336.v2,pk2690,check2690⟩

private noncomputable def pk2691 : Packet EdenMoment.prices 2691 Bundle0336.v3 :=
  witness% EdenMoment.prices 2691 Zone336.valid3 Bundle0336.v3
private theorem check2691 : test 2691 Bundle0336.v3 (EdenMoment.prices 2691) pk2691.result = true := by decide +kernel
theorem ok2691 : Done EdenMoment.prices 2691 := ⟨Bundle0336.v3,pk2691,check2691⟩
theorem ready : Complete prices 2688 2692 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2688) (EdenMoment.single ok2689)) (EdenMoment.merge (EdenMoment.single ok2690) (EdenMoment.single ok2691)))
end TiltSeg0672
#print axioms TiltSeg0672.ready
