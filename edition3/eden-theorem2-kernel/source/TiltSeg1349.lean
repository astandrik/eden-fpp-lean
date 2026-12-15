import TiltDB
import TiltImport
import Zone0674
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1349

private noncomputable def pk5396 : Packet EdenMoment.prices 5396 Bundle0674.v4 :=
  witness% EdenMoment.prices 5396 Zone674.valid4 Bundle0674.v4
private theorem check5396 : test 5396 Bundle0674.v4 (EdenMoment.prices 5396) pk5396.result = true := by decide +kernel
theorem ok5396 : Done EdenMoment.prices 5396 := ⟨Bundle0674.v4,pk5396,check5396⟩

private noncomputable def pk5397 : Packet EdenMoment.prices 5397 Bundle0674.v5 :=
  witness% EdenMoment.prices 5397 Zone674.valid5 Bundle0674.v5
private theorem check5397 : test 5397 Bundle0674.v5 (EdenMoment.prices 5397) pk5397.result = true := by decide +kernel
theorem ok5397 : Done EdenMoment.prices 5397 := ⟨Bundle0674.v5,pk5397,check5397⟩

private noncomputable def pk5398 : Packet EdenMoment.prices 5398 Bundle0674.v6 :=
  witness% EdenMoment.prices 5398 Zone674.valid6 Bundle0674.v6
private theorem check5398 : test 5398 Bundle0674.v6 (EdenMoment.prices 5398) pk5398.result = true := by decide +kernel
theorem ok5398 : Done EdenMoment.prices 5398 := ⟨Bundle0674.v6,pk5398,check5398⟩

private noncomputable def pk5399 : Packet EdenMoment.prices 5399 Bundle0674.v7 :=
  witness% EdenMoment.prices 5399 Zone674.valid7 Bundle0674.v7
private theorem check5399 : test 5399 Bundle0674.v7 (EdenMoment.prices 5399) pk5399.result = true := by decide +kernel
theorem ok5399 : Done EdenMoment.prices 5399 := ⟨Bundle0674.v7,pk5399,check5399⟩
theorem ready : Complete prices 5396 5400 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5396) (EdenMoment.single ok5397)) (EdenMoment.merge (EdenMoment.single ok5398) (EdenMoment.single ok5399)))
end TiltSeg1349
#print axioms TiltSeg1349.ready
