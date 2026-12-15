import TiltDB
import TiltImport
import Zone0142
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0285

private noncomputable def pk1140 : Packet EdenMoment.prices 1140 Bundle0142.v4 :=
  witness% EdenMoment.prices 1140 Zone142.valid4 Bundle0142.v4
private theorem check1140 : test 1140 Bundle0142.v4 (EdenMoment.prices 1140) pk1140.result = true := by decide +kernel
theorem ok1140 : Done EdenMoment.prices 1140 := ⟨Bundle0142.v4,pk1140,check1140⟩

private noncomputable def pk1141 : Packet EdenMoment.prices 1141 Bundle0142.v5 :=
  witness% EdenMoment.prices 1141 Zone142.valid5 Bundle0142.v5
private theorem check1141 : test 1141 Bundle0142.v5 (EdenMoment.prices 1141) pk1141.result = true := by decide +kernel
theorem ok1141 : Done EdenMoment.prices 1141 := ⟨Bundle0142.v5,pk1141,check1141⟩

private noncomputable def pk1142 : Packet EdenMoment.prices 1142 Bundle0142.v6 :=
  witness% EdenMoment.prices 1142 Zone142.valid6 Bundle0142.v6
private theorem check1142 : test 1142 Bundle0142.v6 (EdenMoment.prices 1142) pk1142.result = true := by decide +kernel
theorem ok1142 : Done EdenMoment.prices 1142 := ⟨Bundle0142.v6,pk1142,check1142⟩

private noncomputable def pk1143 : Packet EdenMoment.prices 1143 Bundle0142.v7 :=
  witness% EdenMoment.prices 1143 Zone142.valid7 Bundle0142.v7
private theorem check1143 : test 1143 Bundle0142.v7 (EdenMoment.prices 1143) pk1143.result = true := by decide +kernel
theorem ok1143 : Done EdenMoment.prices 1143 := ⟨Bundle0142.v7,pk1143,check1143⟩
theorem ready : Complete prices 1140 1144 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1140) (EdenMoment.single ok1141)) (EdenMoment.merge (EdenMoment.single ok1142) (EdenMoment.single ok1143)))
end TiltSeg0285
#print axioms TiltSeg0285.ready
