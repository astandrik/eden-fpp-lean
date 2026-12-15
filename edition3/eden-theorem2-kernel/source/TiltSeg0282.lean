import TiltDB
import TiltImport
import Zone0141
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0282

private noncomputable def pk1128 : Packet EdenMoment.prices 1128 Bundle0141.v0 :=
  witness% EdenMoment.prices 1128 Zone141.valid0 Bundle0141.v0
private theorem check1128 : test 1128 Bundle0141.v0 (EdenMoment.prices 1128) pk1128.result = true := by decide +kernel
theorem ok1128 : Done EdenMoment.prices 1128 := ⟨Bundle0141.v0,pk1128,check1128⟩

private noncomputable def pk1129 : Packet EdenMoment.prices 1129 Bundle0141.v1 :=
  witness% EdenMoment.prices 1129 Zone141.valid1 Bundle0141.v1
private theorem check1129 : test 1129 Bundle0141.v1 (EdenMoment.prices 1129) pk1129.result = true := by decide +kernel
theorem ok1129 : Done EdenMoment.prices 1129 := ⟨Bundle0141.v1,pk1129,check1129⟩

private noncomputable def pk1130 : Packet EdenMoment.prices 1130 Bundle0141.v2 :=
  witness% EdenMoment.prices 1130 Zone141.valid2 Bundle0141.v2
private theorem check1130 : test 1130 Bundle0141.v2 (EdenMoment.prices 1130) pk1130.result = true := by decide +kernel
theorem ok1130 : Done EdenMoment.prices 1130 := ⟨Bundle0141.v2,pk1130,check1130⟩

private noncomputable def pk1131 : Packet EdenMoment.prices 1131 Bundle0141.v3 :=
  witness% EdenMoment.prices 1131 Zone141.valid3 Bundle0141.v3
private theorem check1131 : test 1131 Bundle0141.v3 (EdenMoment.prices 1131) pk1131.result = true := by decide +kernel
theorem ok1131 : Done EdenMoment.prices 1131 := ⟨Bundle0141.v3,pk1131,check1131⟩
theorem ready : Complete prices 1128 1132 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1128) (EdenMoment.single ok1129)) (EdenMoment.merge (EdenMoment.single ok1130) (EdenMoment.single ok1131)))
end TiltSeg0282
#print axioms TiltSeg0282.ready
