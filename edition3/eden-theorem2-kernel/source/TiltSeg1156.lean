import TiltDB
import TiltImport
import Zone0578
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1156

private noncomputable def pk4624 : Packet EdenMoment.prices 4624 Bundle0578.v0 :=
  witness% EdenMoment.prices 4624 Zone578.valid0 Bundle0578.v0
private theorem check4624 : test 4624 Bundle0578.v0 (EdenMoment.prices 4624) pk4624.result = true := by decide +kernel
theorem ok4624 : Done EdenMoment.prices 4624 := ⟨Bundle0578.v0,pk4624,check4624⟩

private noncomputable def pk4625 : Packet EdenMoment.prices 4625 Bundle0578.v1 :=
  witness% EdenMoment.prices 4625 Zone578.valid1 Bundle0578.v1
private theorem check4625 : test 4625 Bundle0578.v1 (EdenMoment.prices 4625) pk4625.result = true := by decide +kernel
theorem ok4625 : Done EdenMoment.prices 4625 := ⟨Bundle0578.v1,pk4625,check4625⟩

private noncomputable def pk4626 : Packet EdenMoment.prices 4626 Bundle0578.v2 :=
  witness% EdenMoment.prices 4626 Zone578.valid2 Bundle0578.v2
private theorem check4626 : test 4626 Bundle0578.v2 (EdenMoment.prices 4626) pk4626.result = true := by decide +kernel
theorem ok4626 : Done EdenMoment.prices 4626 := ⟨Bundle0578.v2,pk4626,check4626⟩

private noncomputable def pk4627 : Packet EdenMoment.prices 4627 Bundle0578.v3 :=
  witness% EdenMoment.prices 4627 Zone578.valid3 Bundle0578.v3
private theorem check4627 : test 4627 Bundle0578.v3 (EdenMoment.prices 4627) pk4627.result = true := by decide +kernel
theorem ok4627 : Done EdenMoment.prices 4627 := ⟨Bundle0578.v3,pk4627,check4627⟩
theorem ready : Complete prices 4624 4628 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4624) (EdenMoment.single ok4625)) (EdenMoment.merge (EdenMoment.single ok4626) (EdenMoment.single ok4627)))
end TiltSeg1156
#print axioms TiltSeg1156.ready
