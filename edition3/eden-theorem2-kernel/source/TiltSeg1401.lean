import TiltDB
import TiltImport
import Zone0700
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1401

private noncomputable def pk5604 : Packet EdenMoment.prices 5604 Bundle0700.v4 :=
  witness% EdenMoment.prices 5604 Zone700.valid4 Bundle0700.v4
private theorem check5604 : test 5604 Bundle0700.v4 (EdenMoment.prices 5604) pk5604.result = true := by decide +kernel
theorem ok5604 : Done EdenMoment.prices 5604 := ⟨Bundle0700.v4,pk5604,check5604⟩

private noncomputable def pk5605 : Packet EdenMoment.prices 5605 Bundle0700.v5 :=
  witness% EdenMoment.prices 5605 Zone700.valid5 Bundle0700.v5
private theorem check5605 : test 5605 Bundle0700.v5 (EdenMoment.prices 5605) pk5605.result = true := by decide +kernel
theorem ok5605 : Done EdenMoment.prices 5605 := ⟨Bundle0700.v5,pk5605,check5605⟩

private noncomputable def pk5606 : Packet EdenMoment.prices 5606 Bundle0700.v6 :=
  witness% EdenMoment.prices 5606 Zone700.valid6 Bundle0700.v6
private theorem check5606 : test 5606 Bundle0700.v6 (EdenMoment.prices 5606) pk5606.result = true := by decide +kernel
theorem ok5606 : Done EdenMoment.prices 5606 := ⟨Bundle0700.v6,pk5606,check5606⟩

private noncomputable def pk5607 : Packet EdenMoment.prices 5607 Bundle0700.v7 :=
  witness% EdenMoment.prices 5607 Zone700.valid7 Bundle0700.v7
private theorem check5607 : test 5607 Bundle0700.v7 (EdenMoment.prices 5607) pk5607.result = true := by decide +kernel
theorem ok5607 : Done EdenMoment.prices 5607 := ⟨Bundle0700.v7,pk5607,check5607⟩
theorem ready : Complete prices 5604 5608 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5604) (EdenMoment.single ok5605)) (EdenMoment.merge (EdenMoment.single ok5606) (EdenMoment.single ok5607)))
end TiltSeg1401
#print axioms TiltSeg1401.ready
