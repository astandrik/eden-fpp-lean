import TiltDB
import TiltImport
import Zone0087
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0175

private noncomputable def pk700 : Packet EdenMoment.prices 700 Bundle0087.v4 :=
  witness% EdenMoment.prices 700 Zone87.valid4 Bundle0087.v4
private theorem check700 : test 700 Bundle0087.v4 (EdenMoment.prices 700) pk700.result = true := by decide +kernel
theorem ok700 : Done EdenMoment.prices 700 := ⟨Bundle0087.v4,pk700,check700⟩

private noncomputable def pk701 : Packet EdenMoment.prices 701 Bundle0087.v5 :=
  witness% EdenMoment.prices 701 Zone87.valid5 Bundle0087.v5
private theorem check701 : test 701 Bundle0087.v5 (EdenMoment.prices 701) pk701.result = true := by decide +kernel
theorem ok701 : Done EdenMoment.prices 701 := ⟨Bundle0087.v5,pk701,check701⟩

private noncomputable def pk702 : Packet EdenMoment.prices 702 Bundle0087.v6 :=
  witness% EdenMoment.prices 702 Zone87.valid6 Bundle0087.v6
private theorem check702 : test 702 Bundle0087.v6 (EdenMoment.prices 702) pk702.result = true := by decide +kernel
theorem ok702 : Done EdenMoment.prices 702 := ⟨Bundle0087.v6,pk702,check702⟩

private noncomputable def pk703 : Packet EdenMoment.prices 703 Bundle0087.v7 :=
  witness% EdenMoment.prices 703 Zone87.valid7 Bundle0087.v7
private theorem check703 : test 703 Bundle0087.v7 (EdenMoment.prices 703) pk703.result = true := by decide +kernel
theorem ok703 : Done EdenMoment.prices 703 := ⟨Bundle0087.v7,pk703,check703⟩
theorem ready : Complete prices 700 704 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok700) (EdenMoment.single ok701)) (EdenMoment.merge (EdenMoment.single ok702) (EdenMoment.single ok703)))
end TiltSeg0175
#print axioms TiltSeg0175.ready
