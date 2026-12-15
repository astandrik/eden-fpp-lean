import TiltDB
import TiltImport
import Zone0145
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0290

private noncomputable def pk1160 : Packet EdenMoment.prices 1160 Bundle0145.v0 :=
  witness% EdenMoment.prices 1160 Zone145.valid0 Bundle0145.v0
private theorem check1160 : test 1160 Bundle0145.v0 (EdenMoment.prices 1160) pk1160.result = true := by decide +kernel
theorem ok1160 : Done EdenMoment.prices 1160 := ⟨Bundle0145.v0,pk1160,check1160⟩

private noncomputable def pk1161 : Packet EdenMoment.prices 1161 Bundle0145.v1 :=
  witness% EdenMoment.prices 1161 Zone145.valid1 Bundle0145.v1
private theorem check1161 : test 1161 Bundle0145.v1 (EdenMoment.prices 1161) pk1161.result = true := by decide +kernel
theorem ok1161 : Done EdenMoment.prices 1161 := ⟨Bundle0145.v1,pk1161,check1161⟩

private noncomputable def pk1162 : Packet EdenMoment.prices 1162 Bundle0145.v2 :=
  witness% EdenMoment.prices 1162 Zone145.valid2 Bundle0145.v2
private theorem check1162 : test 1162 Bundle0145.v2 (EdenMoment.prices 1162) pk1162.result = true := by decide +kernel
theorem ok1162 : Done EdenMoment.prices 1162 := ⟨Bundle0145.v2,pk1162,check1162⟩

private noncomputable def pk1163 : Packet EdenMoment.prices 1163 Bundle0145.v3 :=
  witness% EdenMoment.prices 1163 Zone145.valid3 Bundle0145.v3
private theorem check1163 : test 1163 Bundle0145.v3 (EdenMoment.prices 1163) pk1163.result = true := by decide +kernel
theorem ok1163 : Done EdenMoment.prices 1163 := ⟨Bundle0145.v3,pk1163,check1163⟩
theorem ready : Complete prices 1160 1164 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1160) (EdenMoment.single ok1161)) (EdenMoment.merge (EdenMoment.single ok1162) (EdenMoment.single ok1163)))
end TiltSeg0290
#print axioms TiltSeg0290.ready
