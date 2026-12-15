import TiltDB
import TiltImport
import Zone0571
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1142

private noncomputable def pk4568 : Packet EdenMoment.prices 4568 Bundle0571.v0 :=
  witness% EdenMoment.prices 4568 Zone571.valid0 Bundle0571.v0
private theorem check4568 : test 4568 Bundle0571.v0 (EdenMoment.prices 4568) pk4568.result = true := by decide +kernel
theorem ok4568 : Done EdenMoment.prices 4568 := ⟨Bundle0571.v0,pk4568,check4568⟩

private noncomputable def pk4569 : Packet EdenMoment.prices 4569 Bundle0571.v1 :=
  witness% EdenMoment.prices 4569 Zone571.valid1 Bundle0571.v1
private theorem check4569 : test 4569 Bundle0571.v1 (EdenMoment.prices 4569) pk4569.result = true := by decide +kernel
theorem ok4569 : Done EdenMoment.prices 4569 := ⟨Bundle0571.v1,pk4569,check4569⟩

private noncomputable def pk4570 : Packet EdenMoment.prices 4570 Bundle0571.v2 :=
  witness% EdenMoment.prices 4570 Zone571.valid2 Bundle0571.v2
private theorem check4570 : test 4570 Bundle0571.v2 (EdenMoment.prices 4570) pk4570.result = true := by decide +kernel
theorem ok4570 : Done EdenMoment.prices 4570 := ⟨Bundle0571.v2,pk4570,check4570⟩

private noncomputable def pk4571 : Packet EdenMoment.prices 4571 Bundle0571.v3 :=
  witness% EdenMoment.prices 4571 Zone571.valid3 Bundle0571.v3
private theorem check4571 : test 4571 Bundle0571.v3 (EdenMoment.prices 4571) pk4571.result = true := by decide +kernel
theorem ok4571 : Done EdenMoment.prices 4571 := ⟨Bundle0571.v3,pk4571,check4571⟩
theorem ready : Complete prices 4568 4572 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4568) (EdenMoment.single ok4569)) (EdenMoment.merge (EdenMoment.single ok4570) (EdenMoment.single ok4571)))
end TiltSeg1142
#print axioms TiltSeg1142.ready
