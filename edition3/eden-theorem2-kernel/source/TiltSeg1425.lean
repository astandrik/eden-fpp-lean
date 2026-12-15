import TiltDB
import TiltImport
import Zone0712
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1425

private noncomputable def pk5700 : Packet EdenMoment.prices 5700 Bundle0712.v4 :=
  witness% EdenMoment.prices 5700 Zone712.valid4 Bundle0712.v4
private theorem check5700 : test 5700 Bundle0712.v4 (EdenMoment.prices 5700) pk5700.result = true := by decide +kernel
theorem ok5700 : Done EdenMoment.prices 5700 := ⟨Bundle0712.v4,pk5700,check5700⟩

private noncomputable def pk5701 : Packet EdenMoment.prices 5701 Bundle0712.v5 :=
  witness% EdenMoment.prices 5701 Zone712.valid5 Bundle0712.v5
private theorem check5701 : test 5701 Bundle0712.v5 (EdenMoment.prices 5701) pk5701.result = true := by decide +kernel
theorem ok5701 : Done EdenMoment.prices 5701 := ⟨Bundle0712.v5,pk5701,check5701⟩

private noncomputable def pk5702 : Packet EdenMoment.prices 5702 Bundle0712.v6 :=
  witness% EdenMoment.prices 5702 Zone712.valid6 Bundle0712.v6
private theorem check5702 : test 5702 Bundle0712.v6 (EdenMoment.prices 5702) pk5702.result = true := by decide +kernel
theorem ok5702 : Done EdenMoment.prices 5702 := ⟨Bundle0712.v6,pk5702,check5702⟩

private noncomputable def pk5703 : Packet EdenMoment.prices 5703 Bundle0712.v7 :=
  witness% EdenMoment.prices 5703 Zone712.valid7 Bundle0712.v7
private theorem check5703 : test 5703 Bundle0712.v7 (EdenMoment.prices 5703) pk5703.result = true := by decide +kernel
theorem ok5703 : Done EdenMoment.prices 5703 := ⟨Bundle0712.v7,pk5703,check5703⟩
theorem ready : Complete prices 5700 5704 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5700) (EdenMoment.single ok5701)) (EdenMoment.merge (EdenMoment.single ok5702) (EdenMoment.single ok5703)))
end TiltSeg1425
#print axioms TiltSeg1425.ready
