import TiltDB
import TiltImport
import Zone0147
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0294

private noncomputable def pk1176 : Packet EdenMoment.prices 1176 Bundle0147.v0 :=
  witness% EdenMoment.prices 1176 Zone147.valid0 Bundle0147.v0
private theorem check1176 : test 1176 Bundle0147.v0 (EdenMoment.prices 1176) pk1176.result = true := by decide +kernel
theorem ok1176 : Done EdenMoment.prices 1176 := ⟨Bundle0147.v0,pk1176,check1176⟩

private noncomputable def pk1177 : Packet EdenMoment.prices 1177 Bundle0147.v1 :=
  witness% EdenMoment.prices 1177 Zone147.valid1 Bundle0147.v1
private theorem check1177 : test 1177 Bundle0147.v1 (EdenMoment.prices 1177) pk1177.result = true := by decide +kernel
theorem ok1177 : Done EdenMoment.prices 1177 := ⟨Bundle0147.v1,pk1177,check1177⟩

private noncomputable def pk1178 : Packet EdenMoment.prices 1178 Bundle0147.v2 :=
  witness% EdenMoment.prices 1178 Zone147.valid2 Bundle0147.v2
private theorem check1178 : test 1178 Bundle0147.v2 (EdenMoment.prices 1178) pk1178.result = true := by decide +kernel
theorem ok1178 : Done EdenMoment.prices 1178 := ⟨Bundle0147.v2,pk1178,check1178⟩

private noncomputable def pk1179 : Packet EdenMoment.prices 1179 Bundle0147.v3 :=
  witness% EdenMoment.prices 1179 Zone147.valid3 Bundle0147.v3
private theorem check1179 : test 1179 Bundle0147.v3 (EdenMoment.prices 1179) pk1179.result = true := by decide +kernel
theorem ok1179 : Done EdenMoment.prices 1179 := ⟨Bundle0147.v3,pk1179,check1179⟩
theorem ready : Complete prices 1176 1180 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1176) (EdenMoment.single ok1177)) (EdenMoment.merge (EdenMoment.single ok1178) (EdenMoment.single ok1179)))
end TiltSeg0294
#print axioms TiltSeg0294.ready
