import TiltDB
import TiltImport
import Zone0337
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0674

private noncomputable def pk2696 : Packet EdenMoment.prices 2696 Bundle0337.v0 :=
  witness% EdenMoment.prices 2696 Zone337.valid0 Bundle0337.v0
private theorem check2696 : test 2696 Bundle0337.v0 (EdenMoment.prices 2696) pk2696.result = true := by decide +kernel
theorem ok2696 : Done EdenMoment.prices 2696 := ⟨Bundle0337.v0,pk2696,check2696⟩

private noncomputable def pk2697 : Packet EdenMoment.prices 2697 Bundle0337.v1 :=
  witness% EdenMoment.prices 2697 Zone337.valid1 Bundle0337.v1
private theorem check2697 : test 2697 Bundle0337.v1 (EdenMoment.prices 2697) pk2697.result = true := by decide +kernel
theorem ok2697 : Done EdenMoment.prices 2697 := ⟨Bundle0337.v1,pk2697,check2697⟩

private noncomputable def pk2698 : Packet EdenMoment.prices 2698 Bundle0337.v2 :=
  witness% EdenMoment.prices 2698 Zone337.valid2 Bundle0337.v2
private theorem check2698 : test 2698 Bundle0337.v2 (EdenMoment.prices 2698) pk2698.result = true := by decide +kernel
theorem ok2698 : Done EdenMoment.prices 2698 := ⟨Bundle0337.v2,pk2698,check2698⟩

private noncomputable def pk2699 : Packet EdenMoment.prices 2699 Bundle0337.v3 :=
  witness% EdenMoment.prices 2699 Zone337.valid3 Bundle0337.v3
private theorem check2699 : test 2699 Bundle0337.v3 (EdenMoment.prices 2699) pk2699.result = true := by decide +kernel
theorem ok2699 : Done EdenMoment.prices 2699 := ⟨Bundle0337.v3,pk2699,check2699⟩
theorem ready : Complete prices 2696 2700 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2696) (EdenMoment.single ok2697)) (EdenMoment.merge (EdenMoment.single ok2698) (EdenMoment.single ok2699)))
end TiltSeg0674
#print axioms TiltSeg0674.ready
