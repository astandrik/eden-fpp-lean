import TiltDB
import TiltImport
import Zone0456
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0913

private noncomputable def pk3652 : Packet EdenMoment.prices 3652 Bundle0456.v4 :=
  witness% EdenMoment.prices 3652 Zone456.valid4 Bundle0456.v4
private theorem check3652 : test 3652 Bundle0456.v4 (EdenMoment.prices 3652) pk3652.result = true := by decide +kernel
theorem ok3652 : Done EdenMoment.prices 3652 := ⟨Bundle0456.v4,pk3652,check3652⟩

private noncomputable def pk3653 : Packet EdenMoment.prices 3653 Bundle0456.v5 :=
  witness% EdenMoment.prices 3653 Zone456.valid5 Bundle0456.v5
private theorem check3653 : test 3653 Bundle0456.v5 (EdenMoment.prices 3653) pk3653.result = true := by decide +kernel
theorem ok3653 : Done EdenMoment.prices 3653 := ⟨Bundle0456.v5,pk3653,check3653⟩

private noncomputable def pk3654 : Packet EdenMoment.prices 3654 Bundle0456.v6 :=
  witness% EdenMoment.prices 3654 Zone456.valid6 Bundle0456.v6
private theorem check3654 : test 3654 Bundle0456.v6 (EdenMoment.prices 3654) pk3654.result = true := by decide +kernel
theorem ok3654 : Done EdenMoment.prices 3654 := ⟨Bundle0456.v6,pk3654,check3654⟩

private noncomputable def pk3655 : Packet EdenMoment.prices 3655 Bundle0456.v7 :=
  witness% EdenMoment.prices 3655 Zone456.valid7 Bundle0456.v7
private theorem check3655 : test 3655 Bundle0456.v7 (EdenMoment.prices 3655) pk3655.result = true := by decide +kernel
theorem ok3655 : Done EdenMoment.prices 3655 := ⟨Bundle0456.v7,pk3655,check3655⟩
theorem ready : Complete prices 3652 3656 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3652) (EdenMoment.single ok3653)) (EdenMoment.merge (EdenMoment.single ok3654) (EdenMoment.single ok3655)))
end TiltSeg0913
#print axioms TiltSeg0913.ready
