import TiltDB
import TiltImport
import Zone0081
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0163

private noncomputable def pk652 : Packet EdenMoment.prices 652 Bundle0081.v4 :=
  witness% EdenMoment.prices 652 Zone81.valid4 Bundle0081.v4
private theorem check652 : test 652 Bundle0081.v4 (EdenMoment.prices 652) pk652.result = true := by decide +kernel
theorem ok652 : Done EdenMoment.prices 652 := ⟨Bundle0081.v4,pk652,check652⟩

private noncomputable def pk653 : Packet EdenMoment.prices 653 Bundle0081.v5 :=
  witness% EdenMoment.prices 653 Zone81.valid5 Bundle0081.v5
private theorem check653 : test 653 Bundle0081.v5 (EdenMoment.prices 653) pk653.result = true := by decide +kernel
theorem ok653 : Done EdenMoment.prices 653 := ⟨Bundle0081.v5,pk653,check653⟩

private noncomputable def pk654 : Packet EdenMoment.prices 654 Bundle0081.v6 :=
  witness% EdenMoment.prices 654 Zone81.valid6 Bundle0081.v6
private theorem check654 : test 654 Bundle0081.v6 (EdenMoment.prices 654) pk654.result = true := by decide +kernel
theorem ok654 : Done EdenMoment.prices 654 := ⟨Bundle0081.v6,pk654,check654⟩

private noncomputable def pk655 : Packet EdenMoment.prices 655 Bundle0081.v7 :=
  witness% EdenMoment.prices 655 Zone81.valid7 Bundle0081.v7
private theorem check655 : test 655 Bundle0081.v7 (EdenMoment.prices 655) pk655.result = true := by decide +kernel
theorem ok655 : Done EdenMoment.prices 655 := ⟨Bundle0081.v7,pk655,check655⟩
theorem ready : Complete prices 652 656 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok652) (EdenMoment.single ok653)) (EdenMoment.merge (EdenMoment.single ok654) (EdenMoment.single ok655)))
end TiltSeg0163
#print axioms TiltSeg0163.ready
