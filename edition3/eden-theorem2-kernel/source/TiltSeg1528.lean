import TiltDB
import TiltImport
import Zone0764
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1528

private noncomputable def pk6112 : Packet EdenMoment.prices 6112 Bundle0764.v0 :=
  witness% EdenMoment.prices 6112 Zone764.valid0 Bundle0764.v0
private theorem check6112 : test 6112 Bundle0764.v0 (EdenMoment.prices 6112) pk6112.result = true := by decide +kernel
theorem ok6112 : Done EdenMoment.prices 6112 := ⟨Bundle0764.v0,pk6112,check6112⟩

private noncomputable def pk6113 : Packet EdenMoment.prices 6113 Bundle0764.v1 :=
  witness% EdenMoment.prices 6113 Zone764.valid1 Bundle0764.v1
private theorem check6113 : test 6113 Bundle0764.v1 (EdenMoment.prices 6113) pk6113.result = true := by decide +kernel
theorem ok6113 : Done EdenMoment.prices 6113 := ⟨Bundle0764.v1,pk6113,check6113⟩

private noncomputable def pk6114 : Packet EdenMoment.prices 6114 Bundle0764.v2 :=
  witness% EdenMoment.prices 6114 Zone764.valid2 Bundle0764.v2
private theorem check6114 : test 6114 Bundle0764.v2 (EdenMoment.prices 6114) pk6114.result = true := by decide +kernel
theorem ok6114 : Done EdenMoment.prices 6114 := ⟨Bundle0764.v2,pk6114,check6114⟩

private noncomputable def pk6115 : Packet EdenMoment.prices 6115 Bundle0764.v3 :=
  witness% EdenMoment.prices 6115 Zone764.valid3 Bundle0764.v3
private theorem check6115 : test 6115 Bundle0764.v3 (EdenMoment.prices 6115) pk6115.result = true := by decide +kernel
theorem ok6115 : Done EdenMoment.prices 6115 := ⟨Bundle0764.v3,pk6115,check6115⟩
theorem ready : Complete prices 6112 6116 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6112) (EdenMoment.single ok6113)) (EdenMoment.merge (EdenMoment.single ok6114) (EdenMoment.single ok6115)))
end TiltSeg1528
#print axioms TiltSeg1528.ready
