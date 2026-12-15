import TiltDB
import TiltImport
import Zone0321
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0643

private noncomputable def pk2572 : Packet EdenMoment.prices 2572 Bundle0321.v4 :=
  witness% EdenMoment.prices 2572 Zone321.valid4 Bundle0321.v4
private theorem check2572 : test 2572 Bundle0321.v4 (EdenMoment.prices 2572) pk2572.result = true := by decide +kernel
theorem ok2572 : Done EdenMoment.prices 2572 := ⟨Bundle0321.v4,pk2572,check2572⟩

private noncomputable def pk2573 : Packet EdenMoment.prices 2573 Bundle0321.v5 :=
  witness% EdenMoment.prices 2573 Zone321.valid5 Bundle0321.v5
private theorem check2573 : test 2573 Bundle0321.v5 (EdenMoment.prices 2573) pk2573.result = true := by decide +kernel
theorem ok2573 : Done EdenMoment.prices 2573 := ⟨Bundle0321.v5,pk2573,check2573⟩

private noncomputable def pk2574 : Packet EdenMoment.prices 2574 Bundle0321.v6 :=
  witness% EdenMoment.prices 2574 Zone321.valid6 Bundle0321.v6
private theorem check2574 : test 2574 Bundle0321.v6 (EdenMoment.prices 2574) pk2574.result = true := by decide +kernel
theorem ok2574 : Done EdenMoment.prices 2574 := ⟨Bundle0321.v6,pk2574,check2574⟩

private noncomputable def pk2575 : Packet EdenMoment.prices 2575 Bundle0321.v7 :=
  witness% EdenMoment.prices 2575 Zone321.valid7 Bundle0321.v7
private theorem check2575 : test 2575 Bundle0321.v7 (EdenMoment.prices 2575) pk2575.result = true := by decide +kernel
theorem ok2575 : Done EdenMoment.prices 2575 := ⟨Bundle0321.v7,pk2575,check2575⟩
theorem ready : Complete prices 2572 2576 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2572) (EdenMoment.single ok2573)) (EdenMoment.merge (EdenMoment.single ok2574) (EdenMoment.single ok2575)))
end TiltSeg0643
#print axioms TiltSeg0643.ready
