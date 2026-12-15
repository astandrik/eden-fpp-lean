import TiltDB
import TiltImport
import Zone0389
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0778

private noncomputable def pk3112 : Packet EdenMoment.prices 3112 Bundle0389.v0 :=
  witness% EdenMoment.prices 3112 Zone389.valid0 Bundle0389.v0
private theorem check3112 : test 3112 Bundle0389.v0 (EdenMoment.prices 3112) pk3112.result = true := by decide +kernel
theorem ok3112 : Done EdenMoment.prices 3112 := ⟨Bundle0389.v0,pk3112,check3112⟩

private noncomputable def pk3113 : Packet EdenMoment.prices 3113 Bundle0389.v1 :=
  witness% EdenMoment.prices 3113 Zone389.valid1 Bundle0389.v1
private theorem check3113 : test 3113 Bundle0389.v1 (EdenMoment.prices 3113) pk3113.result = true := by decide +kernel
theorem ok3113 : Done EdenMoment.prices 3113 := ⟨Bundle0389.v1,pk3113,check3113⟩

private noncomputable def pk3114 : Packet EdenMoment.prices 3114 Bundle0389.v2 :=
  witness% EdenMoment.prices 3114 Zone389.valid2 Bundle0389.v2
private theorem check3114 : test 3114 Bundle0389.v2 (EdenMoment.prices 3114) pk3114.result = true := by decide +kernel
theorem ok3114 : Done EdenMoment.prices 3114 := ⟨Bundle0389.v2,pk3114,check3114⟩

private noncomputable def pk3115 : Packet EdenMoment.prices 3115 Bundle0389.v3 :=
  witness% EdenMoment.prices 3115 Zone389.valid3 Bundle0389.v3
private theorem check3115 : test 3115 Bundle0389.v3 (EdenMoment.prices 3115) pk3115.result = true := by decide +kernel
theorem ok3115 : Done EdenMoment.prices 3115 := ⟨Bundle0389.v3,pk3115,check3115⟩
theorem ready : Complete prices 3112 3116 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3112) (EdenMoment.single ok3113)) (EdenMoment.merge (EdenMoment.single ok3114) (EdenMoment.single ok3115)))
end TiltSeg0778
#print axioms TiltSeg0778.ready
