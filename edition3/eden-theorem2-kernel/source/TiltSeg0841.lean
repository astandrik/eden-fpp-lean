import TiltDB
import TiltImport
import Zone0420
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0841

private noncomputable def pk3364 : Packet EdenMoment.prices 3364 Bundle0420.v4 :=
  witness% EdenMoment.prices 3364 Zone420.valid4 Bundle0420.v4
private theorem check3364 : test 3364 Bundle0420.v4 (EdenMoment.prices 3364) pk3364.result = true := by decide +kernel
theorem ok3364 : Done EdenMoment.prices 3364 := ⟨Bundle0420.v4,pk3364,check3364⟩

private noncomputable def pk3365 : Packet EdenMoment.prices 3365 Bundle0420.v5 :=
  witness% EdenMoment.prices 3365 Zone420.valid5 Bundle0420.v5
private theorem check3365 : test 3365 Bundle0420.v5 (EdenMoment.prices 3365) pk3365.result = true := by decide +kernel
theorem ok3365 : Done EdenMoment.prices 3365 := ⟨Bundle0420.v5,pk3365,check3365⟩

private noncomputable def pk3366 : Packet EdenMoment.prices 3366 Bundle0420.v6 :=
  witness% EdenMoment.prices 3366 Zone420.valid6 Bundle0420.v6
private theorem check3366 : test 3366 Bundle0420.v6 (EdenMoment.prices 3366) pk3366.result = true := by decide +kernel
theorem ok3366 : Done EdenMoment.prices 3366 := ⟨Bundle0420.v6,pk3366,check3366⟩

private noncomputable def pk3367 : Packet EdenMoment.prices 3367 Bundle0420.v7 :=
  witness% EdenMoment.prices 3367 Zone420.valid7 Bundle0420.v7
private theorem check3367 : test 3367 Bundle0420.v7 (EdenMoment.prices 3367) pk3367.result = true := by decide +kernel
theorem ok3367 : Done EdenMoment.prices 3367 := ⟨Bundle0420.v7,pk3367,check3367⟩
theorem ready : Complete prices 3364 3368 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3364) (EdenMoment.single ok3365)) (EdenMoment.merge (EdenMoment.single ok3366) (EdenMoment.single ok3367)))
end TiltSeg0841
#print axioms TiltSeg0841.ready
