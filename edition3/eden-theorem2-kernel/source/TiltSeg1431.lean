import TiltDB
import TiltImport
import Zone0715
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1431

private noncomputable def pk5724 : Packet EdenMoment.prices 5724 Bundle0715.v4 :=
  witness% EdenMoment.prices 5724 Zone715.valid4 Bundle0715.v4
private theorem check5724 : test 5724 Bundle0715.v4 (EdenMoment.prices 5724) pk5724.result = true := by decide +kernel
theorem ok5724 : Done EdenMoment.prices 5724 := ⟨Bundle0715.v4,pk5724,check5724⟩

private noncomputable def pk5725 : Packet EdenMoment.prices 5725 Bundle0715.v5 :=
  witness% EdenMoment.prices 5725 Zone715.valid5 Bundle0715.v5
private theorem check5725 : test 5725 Bundle0715.v5 (EdenMoment.prices 5725) pk5725.result = true := by decide +kernel
theorem ok5725 : Done EdenMoment.prices 5725 := ⟨Bundle0715.v5,pk5725,check5725⟩

private noncomputable def pk5726 : Packet EdenMoment.prices 5726 Bundle0715.v6 :=
  witness% EdenMoment.prices 5726 Zone715.valid6 Bundle0715.v6
private theorem check5726 : test 5726 Bundle0715.v6 (EdenMoment.prices 5726) pk5726.result = true := by decide +kernel
theorem ok5726 : Done EdenMoment.prices 5726 := ⟨Bundle0715.v6,pk5726,check5726⟩

private noncomputable def pk5727 : Packet EdenMoment.prices 5727 Bundle0715.v7 :=
  witness% EdenMoment.prices 5727 Zone715.valid7 Bundle0715.v7
private theorem check5727 : test 5727 Bundle0715.v7 (EdenMoment.prices 5727) pk5727.result = true := by decide +kernel
theorem ok5727 : Done EdenMoment.prices 5727 := ⟨Bundle0715.v7,pk5727,check5727⟩
theorem ready : Complete prices 5724 5728 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5724) (EdenMoment.single ok5725)) (EdenMoment.merge (EdenMoment.single ok5726) (EdenMoment.single ok5727)))
end TiltSeg1431
#print axioms TiltSeg1431.ready
