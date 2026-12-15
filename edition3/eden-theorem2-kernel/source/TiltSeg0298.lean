import TiltDB
import TiltImport
import Zone0149
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0298

private noncomputable def pk1192 : Packet EdenMoment.prices 1192 Bundle0149.v0 :=
  witness% EdenMoment.prices 1192 Zone149.valid0 Bundle0149.v0
private theorem check1192 : test 1192 Bundle0149.v0 (EdenMoment.prices 1192) pk1192.result = true := by decide +kernel
theorem ok1192 : Done EdenMoment.prices 1192 := ⟨Bundle0149.v0,pk1192,check1192⟩

private noncomputable def pk1193 : Packet EdenMoment.prices 1193 Bundle0149.v1 :=
  witness% EdenMoment.prices 1193 Zone149.valid1 Bundle0149.v1
private theorem check1193 : test 1193 Bundle0149.v1 (EdenMoment.prices 1193) pk1193.result = true := by decide +kernel
theorem ok1193 : Done EdenMoment.prices 1193 := ⟨Bundle0149.v1,pk1193,check1193⟩

private noncomputable def pk1194 : Packet EdenMoment.prices 1194 Bundle0149.v2 :=
  witness% EdenMoment.prices 1194 Zone149.valid2 Bundle0149.v2
private theorem check1194 : test 1194 Bundle0149.v2 (EdenMoment.prices 1194) pk1194.result = true := by decide +kernel
theorem ok1194 : Done EdenMoment.prices 1194 := ⟨Bundle0149.v2,pk1194,check1194⟩

private noncomputable def pk1195 : Packet EdenMoment.prices 1195 Bundle0149.v3 :=
  witness% EdenMoment.prices 1195 Zone149.valid3 Bundle0149.v3
private theorem check1195 : test 1195 Bundle0149.v3 (EdenMoment.prices 1195) pk1195.result = true := by decide +kernel
theorem ok1195 : Done EdenMoment.prices 1195 := ⟨Bundle0149.v3,pk1195,check1195⟩
theorem ready : Complete prices 1192 1196 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1192) (EdenMoment.single ok1193)) (EdenMoment.merge (EdenMoment.single ok1194) (EdenMoment.single ok1195)))
end TiltSeg0298
#print axioms TiltSeg0298.ready
