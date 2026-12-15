import TiltDB
import TiltImport
import Zone0142
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0284

private noncomputable def pk1136 : Packet EdenMoment.prices 1136 Bundle0142.v0 :=
  witness% EdenMoment.prices 1136 Zone142.valid0 Bundle0142.v0
private theorem check1136 : test 1136 Bundle0142.v0 (EdenMoment.prices 1136) pk1136.result = true := by decide +kernel
theorem ok1136 : Done EdenMoment.prices 1136 := ⟨Bundle0142.v0,pk1136,check1136⟩

private noncomputable def pk1137 : Packet EdenMoment.prices 1137 Bundle0142.v1 :=
  witness% EdenMoment.prices 1137 Zone142.valid1 Bundle0142.v1
private theorem check1137 : test 1137 Bundle0142.v1 (EdenMoment.prices 1137) pk1137.result = true := by decide +kernel
theorem ok1137 : Done EdenMoment.prices 1137 := ⟨Bundle0142.v1,pk1137,check1137⟩

private noncomputable def pk1138 : Packet EdenMoment.prices 1138 Bundle0142.v2 :=
  witness% EdenMoment.prices 1138 Zone142.valid2 Bundle0142.v2
private theorem check1138 : test 1138 Bundle0142.v2 (EdenMoment.prices 1138) pk1138.result = true := by decide +kernel
theorem ok1138 : Done EdenMoment.prices 1138 := ⟨Bundle0142.v2,pk1138,check1138⟩

private noncomputable def pk1139 : Packet EdenMoment.prices 1139 Bundle0142.v3 :=
  witness% EdenMoment.prices 1139 Zone142.valid3 Bundle0142.v3
private theorem check1139 : test 1139 Bundle0142.v3 (EdenMoment.prices 1139) pk1139.result = true := by decide +kernel
theorem ok1139 : Done EdenMoment.prices 1139 := ⟨Bundle0142.v3,pk1139,check1139⟩
theorem ready : Complete prices 1136 1140 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1136) (EdenMoment.single ok1137)) (EdenMoment.merge (EdenMoment.single ok1138) (EdenMoment.single ok1139)))
end TiltSeg0284
#print axioms TiltSeg0284.ready
