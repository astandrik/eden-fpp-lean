import TiltDB
import TiltImport
import Zone0703
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1406

private noncomputable def pk5624 : Packet EdenMoment.prices 5624 Bundle0703.v0 :=
  witness% EdenMoment.prices 5624 Zone703.valid0 Bundle0703.v0
private theorem check5624 : test 5624 Bundle0703.v0 (EdenMoment.prices 5624) pk5624.result = true := by decide +kernel
theorem ok5624 : Done EdenMoment.prices 5624 := ⟨Bundle0703.v0,pk5624,check5624⟩

private noncomputable def pk5625 : Packet EdenMoment.prices 5625 Bundle0703.v1 :=
  witness% EdenMoment.prices 5625 Zone703.valid1 Bundle0703.v1
private theorem check5625 : test 5625 Bundle0703.v1 (EdenMoment.prices 5625) pk5625.result = true := by decide +kernel
theorem ok5625 : Done EdenMoment.prices 5625 := ⟨Bundle0703.v1,pk5625,check5625⟩

private noncomputable def pk5626 : Packet EdenMoment.prices 5626 Bundle0703.v2 :=
  witness% EdenMoment.prices 5626 Zone703.valid2 Bundle0703.v2
private theorem check5626 : test 5626 Bundle0703.v2 (EdenMoment.prices 5626) pk5626.result = true := by decide +kernel
theorem ok5626 : Done EdenMoment.prices 5626 := ⟨Bundle0703.v2,pk5626,check5626⟩

private noncomputable def pk5627 : Packet EdenMoment.prices 5627 Bundle0703.v3 :=
  witness% EdenMoment.prices 5627 Zone703.valid3 Bundle0703.v3
private theorem check5627 : test 5627 Bundle0703.v3 (EdenMoment.prices 5627) pk5627.result = true := by decide +kernel
theorem ok5627 : Done EdenMoment.prices 5627 := ⟨Bundle0703.v3,pk5627,check5627⟩
theorem ready : Complete prices 5624 5628 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5624) (EdenMoment.single ok5625)) (EdenMoment.merge (EdenMoment.single ok5626) (EdenMoment.single ok5627)))
end TiltSeg1406
#print axioms TiltSeg1406.ready
