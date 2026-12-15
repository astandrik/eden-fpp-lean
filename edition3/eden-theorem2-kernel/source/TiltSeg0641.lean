import TiltDB
import TiltImport
import Zone0320
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0641

private noncomputable def pk2564 : Packet EdenMoment.prices 2564 Bundle0320.v4 :=
  witness% EdenMoment.prices 2564 Zone320.valid4 Bundle0320.v4
private theorem check2564 : test 2564 Bundle0320.v4 (EdenMoment.prices 2564) pk2564.result = true := by decide +kernel
theorem ok2564 : Done EdenMoment.prices 2564 := ⟨Bundle0320.v4,pk2564,check2564⟩

private noncomputable def pk2565 : Packet EdenMoment.prices 2565 Bundle0320.v5 :=
  witness% EdenMoment.prices 2565 Zone320.valid5 Bundle0320.v5
private theorem check2565 : test 2565 Bundle0320.v5 (EdenMoment.prices 2565) pk2565.result = true := by decide +kernel
theorem ok2565 : Done EdenMoment.prices 2565 := ⟨Bundle0320.v5,pk2565,check2565⟩

private noncomputable def pk2566 : Packet EdenMoment.prices 2566 Bundle0320.v6 :=
  witness% EdenMoment.prices 2566 Zone320.valid6 Bundle0320.v6
private theorem check2566 : test 2566 Bundle0320.v6 (EdenMoment.prices 2566) pk2566.result = true := by decide +kernel
theorem ok2566 : Done EdenMoment.prices 2566 := ⟨Bundle0320.v6,pk2566,check2566⟩

private noncomputable def pk2567 : Packet EdenMoment.prices 2567 Bundle0320.v7 :=
  witness% EdenMoment.prices 2567 Zone320.valid7 Bundle0320.v7
private theorem check2567 : test 2567 Bundle0320.v7 (EdenMoment.prices 2567) pk2567.result = true := by decide +kernel
theorem ok2567 : Done EdenMoment.prices 2567 := ⟨Bundle0320.v7,pk2567,check2567⟩
theorem ready : Complete prices 2564 2568 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2564) (EdenMoment.single ok2565)) (EdenMoment.merge (EdenMoment.single ok2566) (EdenMoment.single ok2567)))
end TiltSeg0641
#print axioms TiltSeg0641.ready
