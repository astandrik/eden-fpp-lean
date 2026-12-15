import TiltDB
import TiltImport
import Zone0174
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0349

private noncomputable def pk1396 : Packet EdenMoment.prices 1396 Bundle0174.v4 :=
  witness% EdenMoment.prices 1396 Zone174.valid4 Bundle0174.v4
private theorem check1396 : test 1396 Bundle0174.v4 (EdenMoment.prices 1396) pk1396.result = true := by decide +kernel
theorem ok1396 : Done EdenMoment.prices 1396 := ⟨Bundle0174.v4,pk1396,check1396⟩

private noncomputable def pk1397 : Packet EdenMoment.prices 1397 Bundle0174.v5 :=
  witness% EdenMoment.prices 1397 Zone174.valid5 Bundle0174.v5
private theorem check1397 : test 1397 Bundle0174.v5 (EdenMoment.prices 1397) pk1397.result = true := by decide +kernel
theorem ok1397 : Done EdenMoment.prices 1397 := ⟨Bundle0174.v5,pk1397,check1397⟩

private noncomputable def pk1398 : Packet EdenMoment.prices 1398 Bundle0174.v6 :=
  witness% EdenMoment.prices 1398 Zone174.valid6 Bundle0174.v6
private theorem check1398 : test 1398 Bundle0174.v6 (EdenMoment.prices 1398) pk1398.result = true := by decide +kernel
theorem ok1398 : Done EdenMoment.prices 1398 := ⟨Bundle0174.v6,pk1398,check1398⟩

private noncomputable def pk1399 : Packet EdenMoment.prices 1399 Bundle0174.v7 :=
  witness% EdenMoment.prices 1399 Zone174.valid7 Bundle0174.v7
private theorem check1399 : test 1399 Bundle0174.v7 (EdenMoment.prices 1399) pk1399.result = true := by decide +kernel
theorem ok1399 : Done EdenMoment.prices 1399 := ⟨Bundle0174.v7,pk1399,check1399⟩
theorem ready : Complete prices 1396 1400 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1396) (EdenMoment.single ok1397)) (EdenMoment.merge (EdenMoment.single ok1398) (EdenMoment.single ok1399)))
end TiltSeg0349
#print axioms TiltSeg0349.ready
