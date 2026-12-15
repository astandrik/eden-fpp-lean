import TiltDB
import TiltImport
import Zone0692
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1385

private noncomputable def pk5540 : Packet EdenMoment.prices 5540 Bundle0692.v4 :=
  witness% EdenMoment.prices 5540 Zone692.valid4 Bundle0692.v4
private theorem check5540 : test 5540 Bundle0692.v4 (EdenMoment.prices 5540) pk5540.result = true := by decide +kernel
theorem ok5540 : Done EdenMoment.prices 5540 := ⟨Bundle0692.v4,pk5540,check5540⟩

private noncomputable def pk5541 : Packet EdenMoment.prices 5541 Bundle0692.v5 :=
  witness% EdenMoment.prices 5541 Zone692.valid5 Bundle0692.v5
private theorem check5541 : test 5541 Bundle0692.v5 (EdenMoment.prices 5541) pk5541.result = true := by decide +kernel
theorem ok5541 : Done EdenMoment.prices 5541 := ⟨Bundle0692.v5,pk5541,check5541⟩

private noncomputable def pk5542 : Packet EdenMoment.prices 5542 Bundle0692.v6 :=
  witness% EdenMoment.prices 5542 Zone692.valid6 Bundle0692.v6
private theorem check5542 : test 5542 Bundle0692.v6 (EdenMoment.prices 5542) pk5542.result = true := by decide +kernel
theorem ok5542 : Done EdenMoment.prices 5542 := ⟨Bundle0692.v6,pk5542,check5542⟩

private noncomputable def pk5543 : Packet EdenMoment.prices 5543 Bundle0692.v7 :=
  witness% EdenMoment.prices 5543 Zone692.valid7 Bundle0692.v7
private theorem check5543 : test 5543 Bundle0692.v7 (EdenMoment.prices 5543) pk5543.result = true := by decide +kernel
theorem ok5543 : Done EdenMoment.prices 5543 := ⟨Bundle0692.v7,pk5543,check5543⟩
theorem ready : Complete prices 5540 5544 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5540) (EdenMoment.single ok5541)) (EdenMoment.merge (EdenMoment.single ok5542) (EdenMoment.single ok5543)))
end TiltSeg1385
#print axioms TiltSeg1385.ready
