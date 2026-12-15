import TiltDB
import TiltImport
import Zone0328
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0656

private noncomputable def pk2624 : Packet EdenMoment.prices 2624 Bundle0328.v0 :=
  witness% EdenMoment.prices 2624 Zone328.valid0 Bundle0328.v0
private theorem check2624 : test 2624 Bundle0328.v0 (EdenMoment.prices 2624) pk2624.result = true := by decide +kernel
theorem ok2624 : Done EdenMoment.prices 2624 := ⟨Bundle0328.v0,pk2624,check2624⟩

private noncomputable def pk2625 : Packet EdenMoment.prices 2625 Bundle0328.v1 :=
  witness% EdenMoment.prices 2625 Zone328.valid1 Bundle0328.v1
private theorem check2625 : test 2625 Bundle0328.v1 (EdenMoment.prices 2625) pk2625.result = true := by decide +kernel
theorem ok2625 : Done EdenMoment.prices 2625 := ⟨Bundle0328.v1,pk2625,check2625⟩

private noncomputable def pk2626 : Packet EdenMoment.prices 2626 Bundle0328.v2 :=
  witness% EdenMoment.prices 2626 Zone328.valid2 Bundle0328.v2
private theorem check2626 : test 2626 Bundle0328.v2 (EdenMoment.prices 2626) pk2626.result = true := by decide +kernel
theorem ok2626 : Done EdenMoment.prices 2626 := ⟨Bundle0328.v2,pk2626,check2626⟩

private noncomputable def pk2627 : Packet EdenMoment.prices 2627 Bundle0328.v3 :=
  witness% EdenMoment.prices 2627 Zone328.valid3 Bundle0328.v3
private theorem check2627 : test 2627 Bundle0328.v3 (EdenMoment.prices 2627) pk2627.result = true := by decide +kernel
theorem ok2627 : Done EdenMoment.prices 2627 := ⟨Bundle0328.v3,pk2627,check2627⟩
theorem ready : Complete prices 2624 2628 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2624) (EdenMoment.single ok2625)) (EdenMoment.merge (EdenMoment.single ok2626) (EdenMoment.single ok2627)))
end TiltSeg0656
#print axioms TiltSeg0656.ready
