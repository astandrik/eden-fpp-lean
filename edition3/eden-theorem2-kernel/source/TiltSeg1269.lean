import TiltDB
import TiltImport
import Zone0634
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1269

private noncomputable def pk5076 : Packet EdenMoment.prices 5076 Bundle0634.v4 :=
  witness% EdenMoment.prices 5076 Zone634.valid4 Bundle0634.v4
private theorem check5076 : test 5076 Bundle0634.v4 (EdenMoment.prices 5076) pk5076.result = true := by decide +kernel
theorem ok5076 : Done EdenMoment.prices 5076 := ⟨Bundle0634.v4,pk5076,check5076⟩

private noncomputable def pk5077 : Packet EdenMoment.prices 5077 Bundle0634.v5 :=
  witness% EdenMoment.prices 5077 Zone634.valid5 Bundle0634.v5
private theorem check5077 : test 5077 Bundle0634.v5 (EdenMoment.prices 5077) pk5077.result = true := by decide +kernel
theorem ok5077 : Done EdenMoment.prices 5077 := ⟨Bundle0634.v5,pk5077,check5077⟩

private noncomputable def pk5078 : Packet EdenMoment.prices 5078 Bundle0634.v6 :=
  witness% EdenMoment.prices 5078 Zone634.valid6 Bundle0634.v6
private theorem check5078 : test 5078 Bundle0634.v6 (EdenMoment.prices 5078) pk5078.result = true := by decide +kernel
theorem ok5078 : Done EdenMoment.prices 5078 := ⟨Bundle0634.v6,pk5078,check5078⟩

private noncomputable def pk5079 : Packet EdenMoment.prices 5079 Bundle0634.v7 :=
  witness% EdenMoment.prices 5079 Zone634.valid7 Bundle0634.v7
private theorem check5079 : test 5079 Bundle0634.v7 (EdenMoment.prices 5079) pk5079.result = true := by decide +kernel
theorem ok5079 : Done EdenMoment.prices 5079 := ⟨Bundle0634.v7,pk5079,check5079⟩
theorem ready : Complete prices 5076 5080 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5076) (EdenMoment.single ok5077)) (EdenMoment.merge (EdenMoment.single ok5078) (EdenMoment.single ok5079)))
end TiltSeg1269
#print axioms TiltSeg1269.ready
