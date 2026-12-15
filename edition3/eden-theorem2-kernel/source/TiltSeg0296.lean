import TiltDB
import TiltImport
import Zone0148
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0296

private noncomputable def pk1184 : Packet EdenMoment.prices 1184 Bundle0148.v0 :=
  witness% EdenMoment.prices 1184 Zone148.valid0 Bundle0148.v0
private theorem check1184 : test 1184 Bundle0148.v0 (EdenMoment.prices 1184) pk1184.result = true := by decide +kernel
theorem ok1184 : Done EdenMoment.prices 1184 := ⟨Bundle0148.v0,pk1184,check1184⟩

private noncomputable def pk1185 : Packet EdenMoment.prices 1185 Bundle0148.v1 :=
  witness% EdenMoment.prices 1185 Zone148.valid1 Bundle0148.v1
private theorem check1185 : test 1185 Bundle0148.v1 (EdenMoment.prices 1185) pk1185.result = true := by decide +kernel
theorem ok1185 : Done EdenMoment.prices 1185 := ⟨Bundle0148.v1,pk1185,check1185⟩

private noncomputable def pk1186 : Packet EdenMoment.prices 1186 Bundle0148.v2 :=
  witness% EdenMoment.prices 1186 Zone148.valid2 Bundle0148.v2
private theorem check1186 : test 1186 Bundle0148.v2 (EdenMoment.prices 1186) pk1186.result = true := by decide +kernel
theorem ok1186 : Done EdenMoment.prices 1186 := ⟨Bundle0148.v2,pk1186,check1186⟩

private noncomputable def pk1187 : Packet EdenMoment.prices 1187 Bundle0148.v3 :=
  witness% EdenMoment.prices 1187 Zone148.valid3 Bundle0148.v3
private theorem check1187 : test 1187 Bundle0148.v3 (EdenMoment.prices 1187) pk1187.result = true := by decide +kernel
theorem ok1187 : Done EdenMoment.prices 1187 := ⟨Bundle0148.v3,pk1187,check1187⟩
theorem ready : Complete prices 1184 1188 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1184) (EdenMoment.single ok1185)) (EdenMoment.merge (EdenMoment.single ok1186) (EdenMoment.single ok1187)))
end TiltSeg0296
#print axioms TiltSeg0296.ready
