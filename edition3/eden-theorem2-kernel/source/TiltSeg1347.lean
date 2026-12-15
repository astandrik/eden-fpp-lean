import TiltDB
import TiltImport
import Zone0673
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1347

private noncomputable def pk5388 : Packet EdenMoment.prices 5388 Bundle0673.v4 :=
  witness% EdenMoment.prices 5388 Zone673.valid4 Bundle0673.v4
private theorem check5388 : test 5388 Bundle0673.v4 (EdenMoment.prices 5388) pk5388.result = true := by decide +kernel
theorem ok5388 : Done EdenMoment.prices 5388 := ⟨Bundle0673.v4,pk5388,check5388⟩

private noncomputable def pk5389 : Packet EdenMoment.prices 5389 Bundle0673.v5 :=
  witness% EdenMoment.prices 5389 Zone673.valid5 Bundle0673.v5
private theorem check5389 : test 5389 Bundle0673.v5 (EdenMoment.prices 5389) pk5389.result = true := by decide +kernel
theorem ok5389 : Done EdenMoment.prices 5389 := ⟨Bundle0673.v5,pk5389,check5389⟩

private noncomputable def pk5390 : Packet EdenMoment.prices 5390 Bundle0673.v6 :=
  witness% EdenMoment.prices 5390 Zone673.valid6 Bundle0673.v6
private theorem check5390 : test 5390 Bundle0673.v6 (EdenMoment.prices 5390) pk5390.result = true := by decide +kernel
theorem ok5390 : Done EdenMoment.prices 5390 := ⟨Bundle0673.v6,pk5390,check5390⟩

private noncomputable def pk5391 : Packet EdenMoment.prices 5391 Bundle0673.v7 :=
  witness% EdenMoment.prices 5391 Zone673.valid7 Bundle0673.v7
private theorem check5391 : test 5391 Bundle0673.v7 (EdenMoment.prices 5391) pk5391.result = true := by decide +kernel
theorem ok5391 : Done EdenMoment.prices 5391 := ⟨Bundle0673.v7,pk5391,check5391⟩
theorem ready : Complete prices 5388 5392 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5388) (EdenMoment.single ok5389)) (EdenMoment.merge (EdenMoment.single ok5390) (EdenMoment.single ok5391)))
end TiltSeg1347
#print axioms TiltSeg1347.ready
