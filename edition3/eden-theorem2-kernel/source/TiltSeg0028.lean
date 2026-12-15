import TiltDB
import TiltImport
import Zone0014
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0028

private noncomputable def pk112 : Packet EdenMoment.prices 112 Bundle0014.v0 :=
  witness% EdenMoment.prices 112 Zone14.valid0 Bundle0014.v0
private theorem check112 : test 112 Bundle0014.v0 (EdenMoment.prices 112) pk112.result = true := by decide +kernel
theorem ok112 : Done EdenMoment.prices 112 := ⟨Bundle0014.v0,pk112,check112⟩

private noncomputable def pk113 : Packet EdenMoment.prices 113 Bundle0014.v1 :=
  witness% EdenMoment.prices 113 Zone14.valid1 Bundle0014.v1
private theorem check113 : test 113 Bundle0014.v1 (EdenMoment.prices 113) pk113.result = true := by decide +kernel
theorem ok113 : Done EdenMoment.prices 113 := ⟨Bundle0014.v1,pk113,check113⟩

private noncomputable def pk114 : Packet EdenMoment.prices 114 Bundle0014.v2 :=
  witness% EdenMoment.prices 114 Zone14.valid2 Bundle0014.v2
private theorem check114 : test 114 Bundle0014.v2 (EdenMoment.prices 114) pk114.result = true := by decide +kernel
theorem ok114 : Done EdenMoment.prices 114 := ⟨Bundle0014.v2,pk114,check114⟩

private noncomputable def pk115 : Packet EdenMoment.prices 115 Bundle0014.v3 :=
  witness% EdenMoment.prices 115 Zone14.valid3 Bundle0014.v3
private theorem check115 : test 115 Bundle0014.v3 (EdenMoment.prices 115) pk115.result = true := by decide +kernel
theorem ok115 : Done EdenMoment.prices 115 := ⟨Bundle0014.v3,pk115,check115⟩
theorem ready : Complete prices 112 116 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok112) (EdenMoment.single ok113)) (EdenMoment.merge (EdenMoment.single ok114) (EdenMoment.single ok115)))
end TiltSeg0028
#print axioms TiltSeg0028.ready
