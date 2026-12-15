import TiltDB
import TiltImport
import Zone0322
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0645

private noncomputable def pk2580 : Packet EdenMoment.prices 2580 Bundle0322.v4 :=
  witness% EdenMoment.prices 2580 Zone322.valid4 Bundle0322.v4
private theorem check2580 : test 2580 Bundle0322.v4 (EdenMoment.prices 2580) pk2580.result = true := by decide +kernel
theorem ok2580 : Done EdenMoment.prices 2580 := ⟨Bundle0322.v4,pk2580,check2580⟩

private noncomputable def pk2581 : Packet EdenMoment.prices 2581 Bundle0322.v5 :=
  witness% EdenMoment.prices 2581 Zone322.valid5 Bundle0322.v5
private theorem check2581 : test 2581 Bundle0322.v5 (EdenMoment.prices 2581) pk2581.result = true := by decide +kernel
theorem ok2581 : Done EdenMoment.prices 2581 := ⟨Bundle0322.v5,pk2581,check2581⟩

private noncomputable def pk2582 : Packet EdenMoment.prices 2582 Bundle0322.v6 :=
  witness% EdenMoment.prices 2582 Zone322.valid6 Bundle0322.v6
private theorem check2582 : test 2582 Bundle0322.v6 (EdenMoment.prices 2582) pk2582.result = true := by decide +kernel
theorem ok2582 : Done EdenMoment.prices 2582 := ⟨Bundle0322.v6,pk2582,check2582⟩

private noncomputable def pk2583 : Packet EdenMoment.prices 2583 Bundle0322.v7 :=
  witness% EdenMoment.prices 2583 Zone322.valid7 Bundle0322.v7
private theorem check2583 : test 2583 Bundle0322.v7 (EdenMoment.prices 2583) pk2583.result = true := by decide +kernel
theorem ok2583 : Done EdenMoment.prices 2583 := ⟨Bundle0322.v7,pk2583,check2583⟩
theorem ready : Complete prices 2580 2584 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2580) (EdenMoment.single ok2581)) (EdenMoment.merge (EdenMoment.single ok2582) (EdenMoment.single ok2583)))
end TiltSeg0645
#print axioms TiltSeg0645.ready
