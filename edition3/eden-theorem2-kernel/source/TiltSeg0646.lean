import TiltDB
import TiltImport
import Zone0323
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0646

private noncomputable def pk2584 : Packet EdenMoment.prices 2584 Bundle0323.v0 :=
  witness% EdenMoment.prices 2584 Zone323.valid0 Bundle0323.v0
private theorem check2584 : test 2584 Bundle0323.v0 (EdenMoment.prices 2584) pk2584.result = true := by decide +kernel
theorem ok2584 : Done EdenMoment.prices 2584 := ⟨Bundle0323.v0,pk2584,check2584⟩

private noncomputable def pk2585 : Packet EdenMoment.prices 2585 Bundle0323.v1 :=
  witness% EdenMoment.prices 2585 Zone323.valid1 Bundle0323.v1
private theorem check2585 : test 2585 Bundle0323.v1 (EdenMoment.prices 2585) pk2585.result = true := by decide +kernel
theorem ok2585 : Done EdenMoment.prices 2585 := ⟨Bundle0323.v1,pk2585,check2585⟩

private noncomputable def pk2586 : Packet EdenMoment.prices 2586 Bundle0323.v2 :=
  witness% EdenMoment.prices 2586 Zone323.valid2 Bundle0323.v2
private theorem check2586 : test 2586 Bundle0323.v2 (EdenMoment.prices 2586) pk2586.result = true := by decide +kernel
theorem ok2586 : Done EdenMoment.prices 2586 := ⟨Bundle0323.v2,pk2586,check2586⟩

private noncomputable def pk2587 : Packet EdenMoment.prices 2587 Bundle0323.v3 :=
  witness% EdenMoment.prices 2587 Zone323.valid3 Bundle0323.v3
private theorem check2587 : test 2587 Bundle0323.v3 (EdenMoment.prices 2587) pk2587.result = true := by decide +kernel
theorem ok2587 : Done EdenMoment.prices 2587 := ⟨Bundle0323.v3,pk2587,check2587⟩
theorem ready : Complete prices 2584 2588 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2584) (EdenMoment.single ok2585)) (EdenMoment.merge (EdenMoment.single ok2586) (EdenMoment.single ok2587)))
end TiltSeg0646
#print axioms TiltSeg0646.ready
