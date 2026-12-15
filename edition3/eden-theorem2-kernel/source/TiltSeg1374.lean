import TiltDB
import TiltImport
import Zone0687
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1374

private noncomputable def pk5496 : Packet EdenMoment.prices 5496 Bundle0687.v0 :=
  witness% EdenMoment.prices 5496 Zone687.valid0 Bundle0687.v0
private theorem check5496 : test 5496 Bundle0687.v0 (EdenMoment.prices 5496) pk5496.result = true := by decide +kernel
theorem ok5496 : Done EdenMoment.prices 5496 := ⟨Bundle0687.v0,pk5496,check5496⟩

private noncomputable def pk5497 : Packet EdenMoment.prices 5497 Bundle0687.v1 :=
  witness% EdenMoment.prices 5497 Zone687.valid1 Bundle0687.v1
private theorem check5497 : test 5497 Bundle0687.v1 (EdenMoment.prices 5497) pk5497.result = true := by decide +kernel
theorem ok5497 : Done EdenMoment.prices 5497 := ⟨Bundle0687.v1,pk5497,check5497⟩

private noncomputable def pk5498 : Packet EdenMoment.prices 5498 Bundle0687.v2 :=
  witness% EdenMoment.prices 5498 Zone687.valid2 Bundle0687.v2
private theorem check5498 : test 5498 Bundle0687.v2 (EdenMoment.prices 5498) pk5498.result = true := by decide +kernel
theorem ok5498 : Done EdenMoment.prices 5498 := ⟨Bundle0687.v2,pk5498,check5498⟩

private noncomputable def pk5499 : Packet EdenMoment.prices 5499 Bundle0687.v3 :=
  witness% EdenMoment.prices 5499 Zone687.valid3 Bundle0687.v3
private theorem check5499 : test 5499 Bundle0687.v3 (EdenMoment.prices 5499) pk5499.result = true := by decide +kernel
theorem ok5499 : Done EdenMoment.prices 5499 := ⟨Bundle0687.v3,pk5499,check5499⟩
theorem ready : Complete prices 5496 5500 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5496) (EdenMoment.single ok5497)) (EdenMoment.merge (EdenMoment.single ok5498) (EdenMoment.single ok5499)))
end TiltSeg1374
#print axioms TiltSeg1374.ready
