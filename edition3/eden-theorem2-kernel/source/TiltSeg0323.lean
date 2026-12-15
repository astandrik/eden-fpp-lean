import TiltDB
import TiltImport
import Zone0161
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0323

private noncomputable def pk1292 : Packet EdenMoment.prices 1292 Bundle0161.v4 :=
  witness% EdenMoment.prices 1292 Zone161.valid4 Bundle0161.v4
private theorem check1292 : test 1292 Bundle0161.v4 (EdenMoment.prices 1292) pk1292.result = true := by decide +kernel
theorem ok1292 : Done EdenMoment.prices 1292 := ⟨Bundle0161.v4,pk1292,check1292⟩

private noncomputable def pk1293 : Packet EdenMoment.prices 1293 Bundle0161.v5 :=
  witness% EdenMoment.prices 1293 Zone161.valid5 Bundle0161.v5
private theorem check1293 : test 1293 Bundle0161.v5 (EdenMoment.prices 1293) pk1293.result = true := by decide +kernel
theorem ok1293 : Done EdenMoment.prices 1293 := ⟨Bundle0161.v5,pk1293,check1293⟩

private noncomputable def pk1294 : Packet EdenMoment.prices 1294 Bundle0161.v6 :=
  witness% EdenMoment.prices 1294 Zone161.valid6 Bundle0161.v6
private theorem check1294 : test 1294 Bundle0161.v6 (EdenMoment.prices 1294) pk1294.result = true := by decide +kernel
theorem ok1294 : Done EdenMoment.prices 1294 := ⟨Bundle0161.v6,pk1294,check1294⟩

private noncomputable def pk1295 : Packet EdenMoment.prices 1295 Bundle0161.v7 :=
  witness% EdenMoment.prices 1295 Zone161.valid7 Bundle0161.v7
private theorem check1295 : test 1295 Bundle0161.v7 (EdenMoment.prices 1295) pk1295.result = true := by decide +kernel
theorem ok1295 : Done EdenMoment.prices 1295 := ⟨Bundle0161.v7,pk1295,check1295⟩
theorem ready : Complete prices 1292 1296 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1292) (EdenMoment.single ok1293)) (EdenMoment.merge (EdenMoment.single ok1294) (EdenMoment.single ok1295)))
end TiltSeg0323
#print axioms TiltSeg0323.ready
