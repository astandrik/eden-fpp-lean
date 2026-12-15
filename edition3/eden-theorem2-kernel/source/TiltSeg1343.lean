import TiltDB
import TiltImport
import Zone0671
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1343

private noncomputable def pk5372 : Packet EdenMoment.prices 5372 Bundle0671.v4 :=
  witness% EdenMoment.prices 5372 Zone671.valid4 Bundle0671.v4
private theorem check5372 : test 5372 Bundle0671.v4 (EdenMoment.prices 5372) pk5372.result = true := by decide +kernel
theorem ok5372 : Done EdenMoment.prices 5372 := ⟨Bundle0671.v4,pk5372,check5372⟩

private noncomputable def pk5373 : Packet EdenMoment.prices 5373 Bundle0671.v5 :=
  witness% EdenMoment.prices 5373 Zone671.valid5 Bundle0671.v5
private theorem check5373 : test 5373 Bundle0671.v5 (EdenMoment.prices 5373) pk5373.result = true := by decide +kernel
theorem ok5373 : Done EdenMoment.prices 5373 := ⟨Bundle0671.v5,pk5373,check5373⟩

private noncomputable def pk5374 : Packet EdenMoment.prices 5374 Bundle0671.v6 :=
  witness% EdenMoment.prices 5374 Zone671.valid6 Bundle0671.v6
private theorem check5374 : test 5374 Bundle0671.v6 (EdenMoment.prices 5374) pk5374.result = true := by decide +kernel
theorem ok5374 : Done EdenMoment.prices 5374 := ⟨Bundle0671.v6,pk5374,check5374⟩

private noncomputable def pk5375 : Packet EdenMoment.prices 5375 Bundle0671.v7 :=
  witness% EdenMoment.prices 5375 Zone671.valid7 Bundle0671.v7
private theorem check5375 : test 5375 Bundle0671.v7 (EdenMoment.prices 5375) pk5375.result = true := by decide +kernel
theorem ok5375 : Done EdenMoment.prices 5375 := ⟨Bundle0671.v7,pk5375,check5375⟩
theorem ready : Complete prices 5372 5376 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5372) (EdenMoment.single ok5373)) (EdenMoment.merge (EdenMoment.single ok5374) (EdenMoment.single ok5375)))
end TiltSeg1343
#print axioms TiltSeg1343.ready
