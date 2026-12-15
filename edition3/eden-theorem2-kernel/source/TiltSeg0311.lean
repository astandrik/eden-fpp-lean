import TiltDB
import TiltImport
import Zone0155
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0311

private noncomputable def pk1244 : Packet EdenMoment.prices 1244 Bundle0155.v4 :=
  witness% EdenMoment.prices 1244 Zone155.valid4 Bundle0155.v4
private theorem check1244 : test 1244 Bundle0155.v4 (EdenMoment.prices 1244) pk1244.result = true := by decide +kernel
theorem ok1244 : Done EdenMoment.prices 1244 := ⟨Bundle0155.v4,pk1244,check1244⟩

private noncomputable def pk1245 : Packet EdenMoment.prices 1245 Bundle0155.v5 :=
  witness% EdenMoment.prices 1245 Zone155.valid5 Bundle0155.v5
private theorem check1245 : test 1245 Bundle0155.v5 (EdenMoment.prices 1245) pk1245.result = true := by decide +kernel
theorem ok1245 : Done EdenMoment.prices 1245 := ⟨Bundle0155.v5,pk1245,check1245⟩

private noncomputable def pk1246 : Packet EdenMoment.prices 1246 Bundle0155.v6 :=
  witness% EdenMoment.prices 1246 Zone155.valid6 Bundle0155.v6
private theorem check1246 : test 1246 Bundle0155.v6 (EdenMoment.prices 1246) pk1246.result = true := by decide +kernel
theorem ok1246 : Done EdenMoment.prices 1246 := ⟨Bundle0155.v6,pk1246,check1246⟩

private noncomputable def pk1247 : Packet EdenMoment.prices 1247 Bundle0155.v7 :=
  witness% EdenMoment.prices 1247 Zone155.valid7 Bundle0155.v7
private theorem check1247 : test 1247 Bundle0155.v7 (EdenMoment.prices 1247) pk1247.result = true := by decide +kernel
theorem ok1247 : Done EdenMoment.prices 1247 := ⟨Bundle0155.v7,pk1247,check1247⟩
theorem ready : Complete prices 1244 1248 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1244) (EdenMoment.single ok1245)) (EdenMoment.merge (EdenMoment.single ok1246) (EdenMoment.single ok1247)))
end TiltSeg0311
#print axioms TiltSeg0311.ready
