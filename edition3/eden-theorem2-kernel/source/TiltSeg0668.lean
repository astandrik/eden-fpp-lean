import TiltDB
import TiltImport
import Zone0334
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0668

private noncomputable def pk2672 : Packet EdenMoment.prices 2672 Bundle0334.v0 :=
  witness% EdenMoment.prices 2672 Zone334.valid0 Bundle0334.v0
private theorem check2672 : test 2672 Bundle0334.v0 (EdenMoment.prices 2672) pk2672.result = true := by decide +kernel
theorem ok2672 : Done EdenMoment.prices 2672 := ⟨Bundle0334.v0,pk2672,check2672⟩

private noncomputable def pk2673 : Packet EdenMoment.prices 2673 Bundle0334.v1 :=
  witness% EdenMoment.prices 2673 Zone334.valid1 Bundle0334.v1
private theorem check2673 : test 2673 Bundle0334.v1 (EdenMoment.prices 2673) pk2673.result = true := by decide +kernel
theorem ok2673 : Done EdenMoment.prices 2673 := ⟨Bundle0334.v1,pk2673,check2673⟩

private noncomputable def pk2674 : Packet EdenMoment.prices 2674 Bundle0334.v2 :=
  witness% EdenMoment.prices 2674 Zone334.valid2 Bundle0334.v2
private theorem check2674 : test 2674 Bundle0334.v2 (EdenMoment.prices 2674) pk2674.result = true := by decide +kernel
theorem ok2674 : Done EdenMoment.prices 2674 := ⟨Bundle0334.v2,pk2674,check2674⟩

private noncomputable def pk2675 : Packet EdenMoment.prices 2675 Bundle0334.v3 :=
  witness% EdenMoment.prices 2675 Zone334.valid3 Bundle0334.v3
private theorem check2675 : test 2675 Bundle0334.v3 (EdenMoment.prices 2675) pk2675.result = true := by decide +kernel
theorem ok2675 : Done EdenMoment.prices 2675 := ⟨Bundle0334.v3,pk2675,check2675⟩
theorem ready : Complete prices 2672 2676 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2672) (EdenMoment.single ok2673)) (EdenMoment.merge (EdenMoment.single ok2674) (EdenMoment.single ok2675)))
end TiltSeg0668
#print axioms TiltSeg0668.ready
