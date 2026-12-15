import TiltDB
import TiltImport
import Zone0327
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0655

private noncomputable def pk2620 : Packet EdenMoment.prices 2620 Bundle0327.v4 :=
  witness% EdenMoment.prices 2620 Zone327.valid4 Bundle0327.v4
private theorem check2620 : test 2620 Bundle0327.v4 (EdenMoment.prices 2620) pk2620.result = true := by decide +kernel
theorem ok2620 : Done EdenMoment.prices 2620 := ⟨Bundle0327.v4,pk2620,check2620⟩

private noncomputable def pk2621 : Packet EdenMoment.prices 2621 Bundle0327.v5 :=
  witness% EdenMoment.prices 2621 Zone327.valid5 Bundle0327.v5
private theorem check2621 : test 2621 Bundle0327.v5 (EdenMoment.prices 2621) pk2621.result = true := by decide +kernel
theorem ok2621 : Done EdenMoment.prices 2621 := ⟨Bundle0327.v5,pk2621,check2621⟩

private noncomputable def pk2622 : Packet EdenMoment.prices 2622 Bundle0327.v6 :=
  witness% EdenMoment.prices 2622 Zone327.valid6 Bundle0327.v6
private theorem check2622 : test 2622 Bundle0327.v6 (EdenMoment.prices 2622) pk2622.result = true := by decide +kernel
theorem ok2622 : Done EdenMoment.prices 2622 := ⟨Bundle0327.v6,pk2622,check2622⟩

private noncomputable def pk2623 : Packet EdenMoment.prices 2623 Bundle0327.v7 :=
  witness% EdenMoment.prices 2623 Zone327.valid7 Bundle0327.v7
private theorem check2623 : test 2623 Bundle0327.v7 (EdenMoment.prices 2623) pk2623.result = true := by decide +kernel
theorem ok2623 : Done EdenMoment.prices 2623 := ⟨Bundle0327.v7,pk2623,check2623⟩
theorem ready : Complete prices 2620 2624 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2620) (EdenMoment.single ok2621)) (EdenMoment.merge (EdenMoment.single ok2622) (EdenMoment.single ok2623)))
end TiltSeg0655
#print axioms TiltSeg0655.ready
