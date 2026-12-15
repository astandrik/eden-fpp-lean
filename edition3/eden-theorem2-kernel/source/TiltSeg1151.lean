import TiltDB
import TiltImport
import Zone0575
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1151

private noncomputable def pk4604 : Packet EdenMoment.prices 4604 Bundle0575.v4 :=
  witness% EdenMoment.prices 4604 Zone575.valid4 Bundle0575.v4
private theorem check4604 : test 4604 Bundle0575.v4 (EdenMoment.prices 4604) pk4604.result = true := by decide +kernel
theorem ok4604 : Done EdenMoment.prices 4604 := ⟨Bundle0575.v4,pk4604,check4604⟩

private noncomputable def pk4605 : Packet EdenMoment.prices 4605 Bundle0575.v5 :=
  witness% EdenMoment.prices 4605 Zone575.valid5 Bundle0575.v5
private theorem check4605 : test 4605 Bundle0575.v5 (EdenMoment.prices 4605) pk4605.result = true := by decide +kernel
theorem ok4605 : Done EdenMoment.prices 4605 := ⟨Bundle0575.v5,pk4605,check4605⟩

private noncomputable def pk4606 : Packet EdenMoment.prices 4606 Bundle0575.v6 :=
  witness% EdenMoment.prices 4606 Zone575.valid6 Bundle0575.v6
private theorem check4606 : test 4606 Bundle0575.v6 (EdenMoment.prices 4606) pk4606.result = true := by decide +kernel
theorem ok4606 : Done EdenMoment.prices 4606 := ⟨Bundle0575.v6,pk4606,check4606⟩

private noncomputable def pk4607 : Packet EdenMoment.prices 4607 Bundle0575.v7 :=
  witness% EdenMoment.prices 4607 Zone575.valid7 Bundle0575.v7
private theorem check4607 : test 4607 Bundle0575.v7 (EdenMoment.prices 4607) pk4607.result = true := by decide +kernel
theorem ok4607 : Done EdenMoment.prices 4607 := ⟨Bundle0575.v7,pk4607,check4607⟩
theorem ready : Complete prices 4604 4608 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4604) (EdenMoment.single ok4605)) (EdenMoment.merge (EdenMoment.single ok4606) (EdenMoment.single ok4607)))
end TiltSeg1151
#print axioms TiltSeg1151.ready
