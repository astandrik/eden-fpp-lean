import TiltDB
import TiltImport
import Zone0545
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1091

private noncomputable def pk4364 : Packet EdenMoment.prices 4364 Bundle0545.v4 :=
  witness% EdenMoment.prices 4364 Zone545.valid4 Bundle0545.v4
private theorem check4364 : test 4364 Bundle0545.v4 (EdenMoment.prices 4364) pk4364.result = true := by decide +kernel
theorem ok4364 : Done EdenMoment.prices 4364 := ⟨Bundle0545.v4,pk4364,check4364⟩

private noncomputable def pk4365 : Packet EdenMoment.prices 4365 Bundle0545.v5 :=
  witness% EdenMoment.prices 4365 Zone545.valid5 Bundle0545.v5
private theorem check4365 : test 4365 Bundle0545.v5 (EdenMoment.prices 4365) pk4365.result = true := by decide +kernel
theorem ok4365 : Done EdenMoment.prices 4365 := ⟨Bundle0545.v5,pk4365,check4365⟩

private noncomputable def pk4366 : Packet EdenMoment.prices 4366 Bundle0545.v6 :=
  witness% EdenMoment.prices 4366 Zone545.valid6 Bundle0545.v6
private theorem check4366 : test 4366 Bundle0545.v6 (EdenMoment.prices 4366) pk4366.result = true := by decide +kernel
theorem ok4366 : Done EdenMoment.prices 4366 := ⟨Bundle0545.v6,pk4366,check4366⟩

private noncomputable def pk4367 : Packet EdenMoment.prices 4367 Bundle0545.v7 :=
  witness% EdenMoment.prices 4367 Zone545.valid7 Bundle0545.v7
private theorem check4367 : test 4367 Bundle0545.v7 (EdenMoment.prices 4367) pk4367.result = true := by decide +kernel
theorem ok4367 : Done EdenMoment.prices 4367 := ⟨Bundle0545.v7,pk4367,check4367⟩
theorem ready : Complete prices 4364 4368 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4364) (EdenMoment.single ok4365)) (EdenMoment.merge (EdenMoment.single ok4366) (EdenMoment.single ok4367)))
end TiltSeg1091
#print axioms TiltSeg1091.ready
