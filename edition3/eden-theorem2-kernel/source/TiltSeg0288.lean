import TiltDB
import TiltImport
import Zone0144
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0288

private noncomputable def pk1152 : Packet EdenMoment.prices 1152 Bundle0144.v0 :=
  witness% EdenMoment.prices 1152 Zone144.valid0 Bundle0144.v0
private theorem check1152 : test 1152 Bundle0144.v0 (EdenMoment.prices 1152) pk1152.result = true := by decide +kernel
theorem ok1152 : Done EdenMoment.prices 1152 := ⟨Bundle0144.v0,pk1152,check1152⟩

private noncomputable def pk1153 : Packet EdenMoment.prices 1153 Bundle0144.v1 :=
  witness% EdenMoment.prices 1153 Zone144.valid1 Bundle0144.v1
private theorem check1153 : test 1153 Bundle0144.v1 (EdenMoment.prices 1153) pk1153.result = true := by decide +kernel
theorem ok1153 : Done EdenMoment.prices 1153 := ⟨Bundle0144.v1,pk1153,check1153⟩

private noncomputable def pk1154 : Packet EdenMoment.prices 1154 Bundle0144.v2 :=
  witness% EdenMoment.prices 1154 Zone144.valid2 Bundle0144.v2
private theorem check1154 : test 1154 Bundle0144.v2 (EdenMoment.prices 1154) pk1154.result = true := by decide +kernel
theorem ok1154 : Done EdenMoment.prices 1154 := ⟨Bundle0144.v2,pk1154,check1154⟩

private noncomputable def pk1155 : Packet EdenMoment.prices 1155 Bundle0144.v3 :=
  witness% EdenMoment.prices 1155 Zone144.valid3 Bundle0144.v3
private theorem check1155 : test 1155 Bundle0144.v3 (EdenMoment.prices 1155) pk1155.result = true := by decide +kernel
theorem ok1155 : Done EdenMoment.prices 1155 := ⟨Bundle0144.v3,pk1155,check1155⟩
theorem ready : Complete prices 1152 1156 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1152) (EdenMoment.single ok1153)) (EdenMoment.merge (EdenMoment.single ok1154) (EdenMoment.single ok1155)))
end TiltSeg0288
#print axioms TiltSeg0288.ready
