import TiltDB
import TiltImport
import Zone0337
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0675

private noncomputable def pk2700 : Packet EdenMoment.prices 2700 Bundle0337.v4 :=
  witness% EdenMoment.prices 2700 Zone337.valid4 Bundle0337.v4
private theorem check2700 : test 2700 Bundle0337.v4 (EdenMoment.prices 2700) pk2700.result = true := by decide +kernel
theorem ok2700 : Done EdenMoment.prices 2700 := ⟨Bundle0337.v4,pk2700,check2700⟩

private noncomputable def pk2701 : Packet EdenMoment.prices 2701 Bundle0337.v5 :=
  witness% EdenMoment.prices 2701 Zone337.valid5 Bundle0337.v5
private theorem check2701 : test 2701 Bundle0337.v5 (EdenMoment.prices 2701) pk2701.result = true := by decide +kernel
theorem ok2701 : Done EdenMoment.prices 2701 := ⟨Bundle0337.v5,pk2701,check2701⟩

private noncomputable def pk2702 : Packet EdenMoment.prices 2702 Bundle0337.v6 :=
  witness% EdenMoment.prices 2702 Zone337.valid6 Bundle0337.v6
private theorem check2702 : test 2702 Bundle0337.v6 (EdenMoment.prices 2702) pk2702.result = true := by decide +kernel
theorem ok2702 : Done EdenMoment.prices 2702 := ⟨Bundle0337.v6,pk2702,check2702⟩

private noncomputable def pk2703 : Packet EdenMoment.prices 2703 Bundle0337.v7 :=
  witness% EdenMoment.prices 2703 Zone337.valid7 Bundle0337.v7
private theorem check2703 : test 2703 Bundle0337.v7 (EdenMoment.prices 2703) pk2703.result = true := by decide +kernel
theorem ok2703 : Done EdenMoment.prices 2703 := ⟨Bundle0337.v7,pk2703,check2703⟩
theorem ready : Complete prices 2700 2704 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2700) (EdenMoment.single ok2701)) (EdenMoment.merge (EdenMoment.single ok2702) (EdenMoment.single ok2703)))
end TiltSeg0675
#print axioms TiltSeg0675.ready
