import TiltDB
import TiltImport
import Zone0452
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0905

private noncomputable def pk3620 : Packet EdenMoment.prices 3620 Bundle0452.v4 :=
  witness% EdenMoment.prices 3620 Zone452.valid4 Bundle0452.v4
private theorem check3620 : test 3620 Bundle0452.v4 (EdenMoment.prices 3620) pk3620.result = true := by decide +kernel
theorem ok3620 : Done EdenMoment.prices 3620 := ⟨Bundle0452.v4,pk3620,check3620⟩

private noncomputable def pk3621 : Packet EdenMoment.prices 3621 Bundle0452.v5 :=
  witness% EdenMoment.prices 3621 Zone452.valid5 Bundle0452.v5
private theorem check3621 : test 3621 Bundle0452.v5 (EdenMoment.prices 3621) pk3621.result = true := by decide +kernel
theorem ok3621 : Done EdenMoment.prices 3621 := ⟨Bundle0452.v5,pk3621,check3621⟩

private noncomputable def pk3622 : Packet EdenMoment.prices 3622 Bundle0452.v6 :=
  witness% EdenMoment.prices 3622 Zone452.valid6 Bundle0452.v6
private theorem check3622 : test 3622 Bundle0452.v6 (EdenMoment.prices 3622) pk3622.result = true := by decide +kernel
theorem ok3622 : Done EdenMoment.prices 3622 := ⟨Bundle0452.v6,pk3622,check3622⟩

private noncomputable def pk3623 : Packet EdenMoment.prices 3623 Bundle0452.v7 :=
  witness% EdenMoment.prices 3623 Zone452.valid7 Bundle0452.v7
private theorem check3623 : test 3623 Bundle0452.v7 (EdenMoment.prices 3623) pk3623.result = true := by decide +kernel
theorem ok3623 : Done EdenMoment.prices 3623 := ⟨Bundle0452.v7,pk3623,check3623⟩
theorem ready : Complete prices 3620 3624 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3620) (EdenMoment.single ok3621)) (EdenMoment.merge (EdenMoment.single ok3622) (EdenMoment.single ok3623)))
end TiltSeg0905
#print axioms TiltSeg0905.ready
