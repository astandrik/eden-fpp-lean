import TiltDB
import TiltImport
import Zone0317
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0635

private noncomputable def pk2540 : Packet EdenMoment.prices 2540 Bundle0317.v4 :=
  witness% EdenMoment.prices 2540 Zone317.valid4 Bundle0317.v4
private theorem check2540 : test 2540 Bundle0317.v4 (EdenMoment.prices 2540) pk2540.result = true := by decide +kernel
theorem ok2540 : Done EdenMoment.prices 2540 := ⟨Bundle0317.v4,pk2540,check2540⟩

private noncomputable def pk2541 : Packet EdenMoment.prices 2541 Bundle0317.v5 :=
  witness% EdenMoment.prices 2541 Zone317.valid5 Bundle0317.v5
private theorem check2541 : test 2541 Bundle0317.v5 (EdenMoment.prices 2541) pk2541.result = true := by decide +kernel
theorem ok2541 : Done EdenMoment.prices 2541 := ⟨Bundle0317.v5,pk2541,check2541⟩

private noncomputable def pk2542 : Packet EdenMoment.prices 2542 Bundle0317.v6 :=
  witness% EdenMoment.prices 2542 Zone317.valid6 Bundle0317.v6
private theorem check2542 : test 2542 Bundle0317.v6 (EdenMoment.prices 2542) pk2542.result = true := by decide +kernel
theorem ok2542 : Done EdenMoment.prices 2542 := ⟨Bundle0317.v6,pk2542,check2542⟩

private noncomputable def pk2543 : Packet EdenMoment.prices 2543 Bundle0317.v7 :=
  witness% EdenMoment.prices 2543 Zone317.valid7 Bundle0317.v7
private theorem check2543 : test 2543 Bundle0317.v7 (EdenMoment.prices 2543) pk2543.result = true := by decide +kernel
theorem ok2543 : Done EdenMoment.prices 2543 := ⟨Bundle0317.v7,pk2543,check2543⟩
theorem ready : Complete prices 2540 2544 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2540) (EdenMoment.single ok2541)) (EdenMoment.merge (EdenMoment.single ok2542) (EdenMoment.single ok2543)))
end TiltSeg0635
#print axioms TiltSeg0635.ready
