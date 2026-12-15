import TiltDB
import TiltImport
import Zone0670
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1341

private noncomputable def pk5364 : Packet EdenMoment.prices 5364 Bundle0670.v4 :=
  witness% EdenMoment.prices 5364 Zone670.valid4 Bundle0670.v4
private theorem check5364 : test 5364 Bundle0670.v4 (EdenMoment.prices 5364) pk5364.result = true := by decide +kernel
theorem ok5364 : Done EdenMoment.prices 5364 := ⟨Bundle0670.v4,pk5364,check5364⟩

private noncomputable def pk5365 : Packet EdenMoment.prices 5365 Bundle0670.v5 :=
  witness% EdenMoment.prices 5365 Zone670.valid5 Bundle0670.v5
private theorem check5365 : test 5365 Bundle0670.v5 (EdenMoment.prices 5365) pk5365.result = true := by decide +kernel
theorem ok5365 : Done EdenMoment.prices 5365 := ⟨Bundle0670.v5,pk5365,check5365⟩

private noncomputable def pk5366 : Packet EdenMoment.prices 5366 Bundle0670.v6 :=
  witness% EdenMoment.prices 5366 Zone670.valid6 Bundle0670.v6
private theorem check5366 : test 5366 Bundle0670.v6 (EdenMoment.prices 5366) pk5366.result = true := by decide +kernel
theorem ok5366 : Done EdenMoment.prices 5366 := ⟨Bundle0670.v6,pk5366,check5366⟩

private noncomputable def pk5367 : Packet EdenMoment.prices 5367 Bundle0670.v7 :=
  witness% EdenMoment.prices 5367 Zone670.valid7 Bundle0670.v7
private theorem check5367 : test 5367 Bundle0670.v7 (EdenMoment.prices 5367) pk5367.result = true := by decide +kernel
theorem ok5367 : Done EdenMoment.prices 5367 := ⟨Bundle0670.v7,pk5367,check5367⟩
theorem ready : Complete prices 5364 5368 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5364) (EdenMoment.single ok5365)) (EdenMoment.merge (EdenMoment.single ok5366) (EdenMoment.single ok5367)))
end TiltSeg1341
#print axioms TiltSeg1341.ready
