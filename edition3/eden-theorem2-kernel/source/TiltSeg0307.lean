import TiltDB
import TiltImport
import Zone0153
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0307

private noncomputable def pk1228 : Packet EdenMoment.prices 1228 Bundle0153.v4 :=
  witness% EdenMoment.prices 1228 Zone153.valid4 Bundle0153.v4
private theorem check1228 : test 1228 Bundle0153.v4 (EdenMoment.prices 1228) pk1228.result = true := by decide +kernel
theorem ok1228 : Done EdenMoment.prices 1228 := ⟨Bundle0153.v4,pk1228,check1228⟩

private noncomputable def pk1229 : Packet EdenMoment.prices 1229 Bundle0153.v5 :=
  witness% EdenMoment.prices 1229 Zone153.valid5 Bundle0153.v5
private theorem check1229 : test 1229 Bundle0153.v5 (EdenMoment.prices 1229) pk1229.result = true := by decide +kernel
theorem ok1229 : Done EdenMoment.prices 1229 := ⟨Bundle0153.v5,pk1229,check1229⟩

private noncomputable def pk1230 : Packet EdenMoment.prices 1230 Bundle0153.v6 :=
  witness% EdenMoment.prices 1230 Zone153.valid6 Bundle0153.v6
private theorem check1230 : test 1230 Bundle0153.v6 (EdenMoment.prices 1230) pk1230.result = true := by decide +kernel
theorem ok1230 : Done EdenMoment.prices 1230 := ⟨Bundle0153.v6,pk1230,check1230⟩

private noncomputable def pk1231 : Packet EdenMoment.prices 1231 Bundle0153.v7 :=
  witness% EdenMoment.prices 1231 Zone153.valid7 Bundle0153.v7
private theorem check1231 : test 1231 Bundle0153.v7 (EdenMoment.prices 1231) pk1231.result = true := by decide +kernel
theorem ok1231 : Done EdenMoment.prices 1231 := ⟨Bundle0153.v7,pk1231,check1231⟩
theorem ready : Complete prices 1228 1232 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1228) (EdenMoment.single ok1229)) (EdenMoment.merge (EdenMoment.single ok1230) (EdenMoment.single ok1231)))
end TiltSeg0307
#print axioms TiltSeg0307.ready
