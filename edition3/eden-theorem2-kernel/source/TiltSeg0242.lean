import TiltDB
import TiltImport
import Zone0121
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0242

private noncomputable def pk968 : Packet EdenMoment.prices 968 Bundle0121.v0 :=
  witness% EdenMoment.prices 968 Zone121.valid0 Bundle0121.v0
private theorem check968 : test 968 Bundle0121.v0 (EdenMoment.prices 968) pk968.result = true := by decide +kernel
theorem ok968 : Done EdenMoment.prices 968 := ⟨Bundle0121.v0,pk968,check968⟩

private noncomputable def pk969 : Packet EdenMoment.prices 969 Bundle0121.v1 :=
  witness% EdenMoment.prices 969 Zone121.valid1 Bundle0121.v1
private theorem check969 : test 969 Bundle0121.v1 (EdenMoment.prices 969) pk969.result = true := by decide +kernel
theorem ok969 : Done EdenMoment.prices 969 := ⟨Bundle0121.v1,pk969,check969⟩

private noncomputable def pk970 : Packet EdenMoment.prices 970 Bundle0121.v2 :=
  witness% EdenMoment.prices 970 Zone121.valid2 Bundle0121.v2
private theorem check970 : test 970 Bundle0121.v2 (EdenMoment.prices 970) pk970.result = true := by decide +kernel
theorem ok970 : Done EdenMoment.prices 970 := ⟨Bundle0121.v2,pk970,check970⟩

private noncomputable def pk971 : Packet EdenMoment.prices 971 Bundle0121.v3 :=
  witness% EdenMoment.prices 971 Zone121.valid3 Bundle0121.v3
private theorem check971 : test 971 Bundle0121.v3 (EdenMoment.prices 971) pk971.result = true := by decide +kernel
theorem ok971 : Done EdenMoment.prices 971 := ⟨Bundle0121.v3,pk971,check971⟩
theorem ready : Complete prices 968 972 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok968) (EdenMoment.single ok969)) (EdenMoment.merge (EdenMoment.single ok970) (EdenMoment.single ok971)))
end TiltSeg0242
#print axioms TiltSeg0242.ready
