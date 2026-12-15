import TiltDB
import TiltImport
import Zone0431
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0863

private noncomputable def pk3452 : Packet EdenMoment.prices 3452 Bundle0431.v4 :=
  witness% EdenMoment.prices 3452 Zone431.valid4 Bundle0431.v4
private theorem check3452 : test 3452 Bundle0431.v4 (EdenMoment.prices 3452) pk3452.result = true := by decide +kernel
theorem ok3452 : Done EdenMoment.prices 3452 := ⟨Bundle0431.v4,pk3452,check3452⟩

private noncomputable def pk3453 : Packet EdenMoment.prices 3453 Bundle0431.v5 :=
  witness% EdenMoment.prices 3453 Zone431.valid5 Bundle0431.v5
private theorem check3453 : test 3453 Bundle0431.v5 (EdenMoment.prices 3453) pk3453.result = true := by decide +kernel
theorem ok3453 : Done EdenMoment.prices 3453 := ⟨Bundle0431.v5,pk3453,check3453⟩

private noncomputable def pk3454 : Packet EdenMoment.prices 3454 Bundle0431.v6 :=
  witness% EdenMoment.prices 3454 Zone431.valid6 Bundle0431.v6
private theorem check3454 : test 3454 Bundle0431.v6 (EdenMoment.prices 3454) pk3454.result = true := by decide +kernel
theorem ok3454 : Done EdenMoment.prices 3454 := ⟨Bundle0431.v6,pk3454,check3454⟩

private noncomputable def pk3455 : Packet EdenMoment.prices 3455 Bundle0431.v7 :=
  witness% EdenMoment.prices 3455 Zone431.valid7 Bundle0431.v7
private theorem check3455 : test 3455 Bundle0431.v7 (EdenMoment.prices 3455) pk3455.result = true := by decide +kernel
theorem ok3455 : Done EdenMoment.prices 3455 := ⟨Bundle0431.v7,pk3455,check3455⟩
theorem ready : Complete prices 3452 3456 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3452) (EdenMoment.single ok3453)) (EdenMoment.merge (EdenMoment.single ok3454) (EdenMoment.single ok3455)))
end TiltSeg0863
#print axioms TiltSeg0863.ready
