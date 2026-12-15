import TiltDB
import TiltImport
import Zone0696
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1392

private noncomputable def pk5568 : Packet EdenMoment.prices 5568 Bundle0696.v0 :=
  witness% EdenMoment.prices 5568 Zone696.valid0 Bundle0696.v0
private theorem check5568 : test 5568 Bundle0696.v0 (EdenMoment.prices 5568) pk5568.result = true := by decide +kernel
theorem ok5568 : Done EdenMoment.prices 5568 := ⟨Bundle0696.v0,pk5568,check5568⟩

private noncomputable def pk5569 : Packet EdenMoment.prices 5569 Bundle0696.v1 :=
  witness% EdenMoment.prices 5569 Zone696.valid1 Bundle0696.v1
private theorem check5569 : test 5569 Bundle0696.v1 (EdenMoment.prices 5569) pk5569.result = true := by decide +kernel
theorem ok5569 : Done EdenMoment.prices 5569 := ⟨Bundle0696.v1,pk5569,check5569⟩

private noncomputable def pk5570 : Packet EdenMoment.prices 5570 Bundle0696.v2 :=
  witness% EdenMoment.prices 5570 Zone696.valid2 Bundle0696.v2
private theorem check5570 : test 5570 Bundle0696.v2 (EdenMoment.prices 5570) pk5570.result = true := by decide +kernel
theorem ok5570 : Done EdenMoment.prices 5570 := ⟨Bundle0696.v2,pk5570,check5570⟩

private noncomputable def pk5571 : Packet EdenMoment.prices 5571 Bundle0696.v3 :=
  witness% EdenMoment.prices 5571 Zone696.valid3 Bundle0696.v3
private theorem check5571 : test 5571 Bundle0696.v3 (EdenMoment.prices 5571) pk5571.result = true := by decide +kernel
theorem ok5571 : Done EdenMoment.prices 5571 := ⟨Bundle0696.v3,pk5571,check5571⟩
theorem ready : Complete prices 5568 5572 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5568) (EdenMoment.single ok5569)) (EdenMoment.merge (EdenMoment.single ok5570) (EdenMoment.single ok5571)))
end TiltSeg1392
#print axioms TiltSeg1392.ready
