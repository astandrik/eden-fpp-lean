import TiltDB
import TiltImport
import Zone0149
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0299

private noncomputable def pk1196 : Packet EdenMoment.prices 1196 Bundle0149.v4 :=
  witness% EdenMoment.prices 1196 Zone149.valid4 Bundle0149.v4
private theorem check1196 : test 1196 Bundle0149.v4 (EdenMoment.prices 1196) pk1196.result = true := by decide +kernel
theorem ok1196 : Done EdenMoment.prices 1196 := ⟨Bundle0149.v4,pk1196,check1196⟩

private noncomputable def pk1197 : Packet EdenMoment.prices 1197 Bundle0149.v5 :=
  witness% EdenMoment.prices 1197 Zone149.valid5 Bundle0149.v5
private theorem check1197 : test 1197 Bundle0149.v5 (EdenMoment.prices 1197) pk1197.result = true := by decide +kernel
theorem ok1197 : Done EdenMoment.prices 1197 := ⟨Bundle0149.v5,pk1197,check1197⟩

private noncomputable def pk1198 : Packet EdenMoment.prices 1198 Bundle0149.v6 :=
  witness% EdenMoment.prices 1198 Zone149.valid6 Bundle0149.v6
private theorem check1198 : test 1198 Bundle0149.v6 (EdenMoment.prices 1198) pk1198.result = true := by decide +kernel
theorem ok1198 : Done EdenMoment.prices 1198 := ⟨Bundle0149.v6,pk1198,check1198⟩

private noncomputable def pk1199 : Packet EdenMoment.prices 1199 Bundle0149.v7 :=
  witness% EdenMoment.prices 1199 Zone149.valid7 Bundle0149.v7
private theorem check1199 : test 1199 Bundle0149.v7 (EdenMoment.prices 1199) pk1199.result = true := by decide +kernel
theorem ok1199 : Done EdenMoment.prices 1199 := ⟨Bundle0149.v7,pk1199,check1199⟩
theorem ready : Complete prices 1196 1200 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1196) (EdenMoment.single ok1197)) (EdenMoment.merge (EdenMoment.single ok1198) (EdenMoment.single ok1199)))
end TiltSeg0299
#print axioms TiltSeg0299.ready
