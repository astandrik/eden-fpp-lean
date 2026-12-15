import TiltDB
import TiltImport
import Zone0705
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1410

private noncomputable def pk5640 : Packet EdenMoment.prices 5640 Bundle0705.v0 :=
  witness% EdenMoment.prices 5640 Zone705.valid0 Bundle0705.v0
private theorem check5640 : test 5640 Bundle0705.v0 (EdenMoment.prices 5640) pk5640.result = true := by decide +kernel
theorem ok5640 : Done EdenMoment.prices 5640 := ⟨Bundle0705.v0,pk5640,check5640⟩

private noncomputable def pk5641 : Packet EdenMoment.prices 5641 Bundle0705.v1 :=
  witness% EdenMoment.prices 5641 Zone705.valid1 Bundle0705.v1
private theorem check5641 : test 5641 Bundle0705.v1 (EdenMoment.prices 5641) pk5641.result = true := by decide +kernel
theorem ok5641 : Done EdenMoment.prices 5641 := ⟨Bundle0705.v1,pk5641,check5641⟩

private noncomputable def pk5642 : Packet EdenMoment.prices 5642 Bundle0705.v2 :=
  witness% EdenMoment.prices 5642 Zone705.valid2 Bundle0705.v2
private theorem check5642 : test 5642 Bundle0705.v2 (EdenMoment.prices 5642) pk5642.result = true := by decide +kernel
theorem ok5642 : Done EdenMoment.prices 5642 := ⟨Bundle0705.v2,pk5642,check5642⟩

private noncomputable def pk5643 : Packet EdenMoment.prices 5643 Bundle0705.v3 :=
  witness% EdenMoment.prices 5643 Zone705.valid3 Bundle0705.v3
private theorem check5643 : test 5643 Bundle0705.v3 (EdenMoment.prices 5643) pk5643.result = true := by decide +kernel
theorem ok5643 : Done EdenMoment.prices 5643 := ⟨Bundle0705.v3,pk5643,check5643⟩
theorem ready : Complete prices 5640 5644 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5640) (EdenMoment.single ok5641)) (EdenMoment.merge (EdenMoment.single ok5642) (EdenMoment.single ok5643)))
end TiltSeg1410
#print axioms TiltSeg1410.ready
