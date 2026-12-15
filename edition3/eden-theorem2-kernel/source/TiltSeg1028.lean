import TiltDB
import TiltImport
import Zone0514
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1028

private noncomputable def pk4112 : Packet EdenMoment.prices 4112 Bundle0514.v0 :=
  witness% EdenMoment.prices 4112 Zone514.valid0 Bundle0514.v0
private theorem check4112 : test 4112 Bundle0514.v0 (EdenMoment.prices 4112) pk4112.result = true := by decide +kernel
theorem ok4112 : Done EdenMoment.prices 4112 := ⟨Bundle0514.v0,pk4112,check4112⟩

private noncomputable def pk4113 : Packet EdenMoment.prices 4113 Bundle0514.v1 :=
  witness% EdenMoment.prices 4113 Zone514.valid1 Bundle0514.v1
private theorem check4113 : test 4113 Bundle0514.v1 (EdenMoment.prices 4113) pk4113.result = true := by decide +kernel
theorem ok4113 : Done EdenMoment.prices 4113 := ⟨Bundle0514.v1,pk4113,check4113⟩

private noncomputable def pk4114 : Packet EdenMoment.prices 4114 Bundle0514.v2 :=
  witness% EdenMoment.prices 4114 Zone514.valid2 Bundle0514.v2
private theorem check4114 : test 4114 Bundle0514.v2 (EdenMoment.prices 4114) pk4114.result = true := by decide +kernel
theorem ok4114 : Done EdenMoment.prices 4114 := ⟨Bundle0514.v2,pk4114,check4114⟩

private noncomputable def pk4115 : Packet EdenMoment.prices 4115 Bundle0514.v3 :=
  witness% EdenMoment.prices 4115 Zone514.valid3 Bundle0514.v3
private theorem check4115 : test 4115 Bundle0514.v3 (EdenMoment.prices 4115) pk4115.result = true := by decide +kernel
theorem ok4115 : Done EdenMoment.prices 4115 := ⟨Bundle0514.v3,pk4115,check4115⟩
theorem ready : Complete prices 4112 4116 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4112) (EdenMoment.single ok4113)) (EdenMoment.merge (EdenMoment.single ok4114) (EdenMoment.single ok4115)))
end TiltSeg1028
#print axioms TiltSeg1028.ready
