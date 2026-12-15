import TiltDB
import TiltImport
import Zone0172
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0345

private noncomputable def pk1380 : Packet EdenMoment.prices 1380 Bundle0172.v4 :=
  witness% EdenMoment.prices 1380 Zone172.valid4 Bundle0172.v4
private theorem check1380 : test 1380 Bundle0172.v4 (EdenMoment.prices 1380) pk1380.result = true := by decide +kernel
theorem ok1380 : Done EdenMoment.prices 1380 := ⟨Bundle0172.v4,pk1380,check1380⟩

private noncomputable def pk1381 : Packet EdenMoment.prices 1381 Bundle0172.v5 :=
  witness% EdenMoment.prices 1381 Zone172.valid5 Bundle0172.v5
private theorem check1381 : test 1381 Bundle0172.v5 (EdenMoment.prices 1381) pk1381.result = true := by decide +kernel
theorem ok1381 : Done EdenMoment.prices 1381 := ⟨Bundle0172.v5,pk1381,check1381⟩

private noncomputable def pk1382 : Packet EdenMoment.prices 1382 Bundle0172.v6 :=
  witness% EdenMoment.prices 1382 Zone172.valid6 Bundle0172.v6
private theorem check1382 : test 1382 Bundle0172.v6 (EdenMoment.prices 1382) pk1382.result = true := by decide +kernel
theorem ok1382 : Done EdenMoment.prices 1382 := ⟨Bundle0172.v6,pk1382,check1382⟩

private noncomputable def pk1383 : Packet EdenMoment.prices 1383 Bundle0172.v7 :=
  witness% EdenMoment.prices 1383 Zone172.valid7 Bundle0172.v7
private theorem check1383 : test 1383 Bundle0172.v7 (EdenMoment.prices 1383) pk1383.result = true := by decide +kernel
theorem ok1383 : Done EdenMoment.prices 1383 := ⟨Bundle0172.v7,pk1383,check1383⟩
theorem ready : Complete prices 1380 1384 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1380) (EdenMoment.single ok1381)) (EdenMoment.merge (EdenMoment.single ok1382) (EdenMoment.single ok1383)))
end TiltSeg0345
#print axioms TiltSeg0345.ready
