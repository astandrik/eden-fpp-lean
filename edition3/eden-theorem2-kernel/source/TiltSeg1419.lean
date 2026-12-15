import TiltDB
import TiltImport
import Zone0709
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1419

private noncomputable def pk5676 : Packet EdenMoment.prices 5676 Bundle0709.v4 :=
  witness% EdenMoment.prices 5676 Zone709.valid4 Bundle0709.v4
private theorem check5676 : test 5676 Bundle0709.v4 (EdenMoment.prices 5676) pk5676.result = true := by decide +kernel
theorem ok5676 : Done EdenMoment.prices 5676 := ⟨Bundle0709.v4,pk5676,check5676⟩

private noncomputable def pk5677 : Packet EdenMoment.prices 5677 Bundle0709.v5 :=
  witness% EdenMoment.prices 5677 Zone709.valid5 Bundle0709.v5
private theorem check5677 : test 5677 Bundle0709.v5 (EdenMoment.prices 5677) pk5677.result = true := by decide +kernel
theorem ok5677 : Done EdenMoment.prices 5677 := ⟨Bundle0709.v5,pk5677,check5677⟩

private noncomputable def pk5678 : Packet EdenMoment.prices 5678 Bundle0709.v6 :=
  witness% EdenMoment.prices 5678 Zone709.valid6 Bundle0709.v6
private theorem check5678 : test 5678 Bundle0709.v6 (EdenMoment.prices 5678) pk5678.result = true := by decide +kernel
theorem ok5678 : Done EdenMoment.prices 5678 := ⟨Bundle0709.v6,pk5678,check5678⟩

private noncomputable def pk5679 : Packet EdenMoment.prices 5679 Bundle0709.v7 :=
  witness% EdenMoment.prices 5679 Zone709.valid7 Bundle0709.v7
private theorem check5679 : test 5679 Bundle0709.v7 (EdenMoment.prices 5679) pk5679.result = true := by decide +kernel
theorem ok5679 : Done EdenMoment.prices 5679 := ⟨Bundle0709.v7,pk5679,check5679⟩
theorem ready : Complete prices 5676 5680 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5676) (EdenMoment.single ok5677)) (EdenMoment.merge (EdenMoment.single ok5678) (EdenMoment.single ok5679)))
end TiltSeg1419
#print axioms TiltSeg1419.ready
