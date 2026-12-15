import TiltDB
import TiltImport
import Zone0075
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0151

private noncomputable def pk604 : Packet EdenMoment.prices 604 Bundle0075.v4 :=
  witness% EdenMoment.prices 604 Zone75.valid4 Bundle0075.v4
private theorem check604 : test 604 Bundle0075.v4 (EdenMoment.prices 604) pk604.result = true := by decide +kernel
theorem ok604 : Done EdenMoment.prices 604 := ⟨Bundle0075.v4,pk604,check604⟩

private noncomputable def pk605 : Packet EdenMoment.prices 605 Bundle0075.v5 :=
  witness% EdenMoment.prices 605 Zone75.valid5 Bundle0075.v5
private theorem check605 : test 605 Bundle0075.v5 (EdenMoment.prices 605) pk605.result = true := by decide +kernel
theorem ok605 : Done EdenMoment.prices 605 := ⟨Bundle0075.v5,pk605,check605⟩

private noncomputable def pk606 : Packet EdenMoment.prices 606 Bundle0075.v6 :=
  witness% EdenMoment.prices 606 Zone75.valid6 Bundle0075.v6
private theorem check606 : test 606 Bundle0075.v6 (EdenMoment.prices 606) pk606.result = true := by decide +kernel
theorem ok606 : Done EdenMoment.prices 606 := ⟨Bundle0075.v6,pk606,check606⟩

private noncomputable def pk607 : Packet EdenMoment.prices 607 Bundle0075.v7 :=
  witness% EdenMoment.prices 607 Zone75.valid7 Bundle0075.v7
private theorem check607 : test 607 Bundle0075.v7 (EdenMoment.prices 607) pk607.result = true := by decide +kernel
theorem ok607 : Done EdenMoment.prices 607 := ⟨Bundle0075.v7,pk607,check607⟩
theorem ready : Complete prices 604 608 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok604) (EdenMoment.single ok605)) (EdenMoment.merge (EdenMoment.single ok606) (EdenMoment.single ok607)))
end TiltSeg0151
#print axioms TiltSeg0151.ready
