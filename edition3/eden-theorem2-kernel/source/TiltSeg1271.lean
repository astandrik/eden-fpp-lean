import TiltDB
import TiltImport
import Zone0635
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1271

private noncomputable def pk5084 : Packet EdenMoment.prices 5084 Bundle0635.v4 :=
  witness% EdenMoment.prices 5084 Zone635.valid4 Bundle0635.v4
private theorem check5084 : test 5084 Bundle0635.v4 (EdenMoment.prices 5084) pk5084.result = true := by decide +kernel
theorem ok5084 : Done EdenMoment.prices 5084 := ⟨Bundle0635.v4,pk5084,check5084⟩

private noncomputable def pk5085 : Packet EdenMoment.prices 5085 Bundle0635.v5 :=
  witness% EdenMoment.prices 5085 Zone635.valid5 Bundle0635.v5
private theorem check5085 : test 5085 Bundle0635.v5 (EdenMoment.prices 5085) pk5085.result = true := by decide +kernel
theorem ok5085 : Done EdenMoment.prices 5085 := ⟨Bundle0635.v5,pk5085,check5085⟩

private noncomputable def pk5086 : Packet EdenMoment.prices 5086 Bundle0635.v6 :=
  witness% EdenMoment.prices 5086 Zone635.valid6 Bundle0635.v6
private theorem check5086 : test 5086 Bundle0635.v6 (EdenMoment.prices 5086) pk5086.result = true := by decide +kernel
theorem ok5086 : Done EdenMoment.prices 5086 := ⟨Bundle0635.v6,pk5086,check5086⟩

private noncomputable def pk5087 : Packet EdenMoment.prices 5087 Bundle0635.v7 :=
  witness% EdenMoment.prices 5087 Zone635.valid7 Bundle0635.v7
private theorem check5087 : test 5087 Bundle0635.v7 (EdenMoment.prices 5087) pk5087.result = true := by decide +kernel
theorem ok5087 : Done EdenMoment.prices 5087 := ⟨Bundle0635.v7,pk5087,check5087⟩
theorem ready : Complete prices 5084 5088 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5084) (EdenMoment.single ok5085)) (EdenMoment.merge (EdenMoment.single ok5086) (EdenMoment.single ok5087)))
end TiltSeg1271
#print axioms TiltSeg1271.ready
