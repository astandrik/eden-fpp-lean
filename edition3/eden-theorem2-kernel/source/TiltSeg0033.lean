import TiltDB
import TiltImport
import Zone0016
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0033

private noncomputable def pk132 : Packet EdenMoment.prices 132 Bundle0016.v4 :=
  witness% EdenMoment.prices 132 Zone16.valid4 Bundle0016.v4
private theorem check132 : test 132 Bundle0016.v4 (EdenMoment.prices 132) pk132.result = true := by decide +kernel
theorem ok132 : Done EdenMoment.prices 132 := ⟨Bundle0016.v4,pk132,check132⟩

private noncomputable def pk133 : Packet EdenMoment.prices 133 Bundle0016.v5 :=
  witness% EdenMoment.prices 133 Zone16.valid5 Bundle0016.v5
private theorem check133 : test 133 Bundle0016.v5 (EdenMoment.prices 133) pk133.result = true := by decide +kernel
theorem ok133 : Done EdenMoment.prices 133 := ⟨Bundle0016.v5,pk133,check133⟩

private noncomputable def pk134 : Packet EdenMoment.prices 134 Bundle0016.v6 :=
  witness% EdenMoment.prices 134 Zone16.valid6 Bundle0016.v6
private theorem check134 : test 134 Bundle0016.v6 (EdenMoment.prices 134) pk134.result = true := by decide +kernel
theorem ok134 : Done EdenMoment.prices 134 := ⟨Bundle0016.v6,pk134,check134⟩

private noncomputable def pk135 : Packet EdenMoment.prices 135 Bundle0016.v7 :=
  witness% EdenMoment.prices 135 Zone16.valid7 Bundle0016.v7
private theorem check135 : test 135 Bundle0016.v7 (EdenMoment.prices 135) pk135.result = true := by decide +kernel
theorem ok135 : Done EdenMoment.prices 135 := ⟨Bundle0016.v7,pk135,check135⟩
theorem ready : Complete prices 132 136 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok132) (EdenMoment.single ok133)) (EdenMoment.merge (EdenMoment.single ok134) (EdenMoment.single ok135)))
end TiltSeg0033
#print axioms TiltSeg0033.ready
