import TiltDB
import TiltImport
import Zone0639
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1278

private noncomputable def pk5112 : Packet EdenMoment.prices 5112 Bundle0639.v0 :=
  witness% EdenMoment.prices 5112 Zone639.valid0 Bundle0639.v0
private theorem check5112 : test 5112 Bundle0639.v0 (EdenMoment.prices 5112) pk5112.result = true := by decide +kernel
theorem ok5112 : Done EdenMoment.prices 5112 := ⟨Bundle0639.v0,pk5112,check5112⟩

private noncomputable def pk5113 : Packet EdenMoment.prices 5113 Bundle0639.v1 :=
  witness% EdenMoment.prices 5113 Zone639.valid1 Bundle0639.v1
private theorem check5113 : test 5113 Bundle0639.v1 (EdenMoment.prices 5113) pk5113.result = true := by decide +kernel
theorem ok5113 : Done EdenMoment.prices 5113 := ⟨Bundle0639.v1,pk5113,check5113⟩

private noncomputable def pk5114 : Packet EdenMoment.prices 5114 Bundle0639.v2 :=
  witness% EdenMoment.prices 5114 Zone639.valid2 Bundle0639.v2
private theorem check5114 : test 5114 Bundle0639.v2 (EdenMoment.prices 5114) pk5114.result = true := by decide +kernel
theorem ok5114 : Done EdenMoment.prices 5114 := ⟨Bundle0639.v2,pk5114,check5114⟩

private noncomputable def pk5115 : Packet EdenMoment.prices 5115 Bundle0639.v3 :=
  witness% EdenMoment.prices 5115 Zone639.valid3 Bundle0639.v3
private theorem check5115 : test 5115 Bundle0639.v3 (EdenMoment.prices 5115) pk5115.result = true := by decide +kernel
theorem ok5115 : Done EdenMoment.prices 5115 := ⟨Bundle0639.v3,pk5115,check5115⟩
theorem ready : Complete prices 5112 5116 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5112) (EdenMoment.single ok5113)) (EdenMoment.merge (EdenMoment.single ok5114) (EdenMoment.single ok5115)))
end TiltSeg1278
#print axioms TiltSeg1278.ready
