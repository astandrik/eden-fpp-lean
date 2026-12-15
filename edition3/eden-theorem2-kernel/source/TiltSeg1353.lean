import TiltDB
import TiltImport
import Zone0676
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1353

private noncomputable def pk5412 : Packet EdenMoment.prices 5412 Bundle0676.v4 :=
  witness% EdenMoment.prices 5412 Zone676.valid4 Bundle0676.v4
private theorem check5412 : test 5412 Bundle0676.v4 (EdenMoment.prices 5412) pk5412.result = true := by decide +kernel
theorem ok5412 : Done EdenMoment.prices 5412 := ⟨Bundle0676.v4,pk5412,check5412⟩

private noncomputable def pk5413 : Packet EdenMoment.prices 5413 Bundle0676.v5 :=
  witness% EdenMoment.prices 5413 Zone676.valid5 Bundle0676.v5
private theorem check5413 : test 5413 Bundle0676.v5 (EdenMoment.prices 5413) pk5413.result = true := by decide +kernel
theorem ok5413 : Done EdenMoment.prices 5413 := ⟨Bundle0676.v5,pk5413,check5413⟩

private noncomputable def pk5414 : Packet EdenMoment.prices 5414 Bundle0676.v6 :=
  witness% EdenMoment.prices 5414 Zone676.valid6 Bundle0676.v6
private theorem check5414 : test 5414 Bundle0676.v6 (EdenMoment.prices 5414) pk5414.result = true := by decide +kernel
theorem ok5414 : Done EdenMoment.prices 5414 := ⟨Bundle0676.v6,pk5414,check5414⟩

private noncomputable def pk5415 : Packet EdenMoment.prices 5415 Bundle0676.v7 :=
  witness% EdenMoment.prices 5415 Zone676.valid7 Bundle0676.v7
private theorem check5415 : test 5415 Bundle0676.v7 (EdenMoment.prices 5415) pk5415.result = true := by decide +kernel
theorem ok5415 : Done EdenMoment.prices 5415 := ⟨Bundle0676.v7,pk5415,check5415⟩
theorem ready : Complete prices 5412 5416 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5412) (EdenMoment.single ok5413)) (EdenMoment.merge (EdenMoment.single ok5414) (EdenMoment.single ok5415)))
end TiltSeg1353
#print axioms TiltSeg1353.ready
