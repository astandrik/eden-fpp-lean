import TiltDB
import TiltImport
import Zone0725
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1451

private noncomputable def pk5804 : Packet EdenMoment.prices 5804 Bundle0725.v4 :=
  witness% EdenMoment.prices 5804 Zone725.valid4 Bundle0725.v4
private theorem check5804 : test 5804 Bundle0725.v4 (EdenMoment.prices 5804) pk5804.result = true := by decide +kernel
theorem ok5804 : Done EdenMoment.prices 5804 := ⟨Bundle0725.v4,pk5804,check5804⟩

private noncomputable def pk5805 : Packet EdenMoment.prices 5805 Bundle0725.v5 :=
  witness% EdenMoment.prices 5805 Zone725.valid5 Bundle0725.v5
private theorem check5805 : test 5805 Bundle0725.v5 (EdenMoment.prices 5805) pk5805.result = true := by decide +kernel
theorem ok5805 : Done EdenMoment.prices 5805 := ⟨Bundle0725.v5,pk5805,check5805⟩

private noncomputable def pk5806 : Packet EdenMoment.prices 5806 Bundle0725.v6 :=
  witness% EdenMoment.prices 5806 Zone725.valid6 Bundle0725.v6
private theorem check5806 : test 5806 Bundle0725.v6 (EdenMoment.prices 5806) pk5806.result = true := by decide +kernel
theorem ok5806 : Done EdenMoment.prices 5806 := ⟨Bundle0725.v6,pk5806,check5806⟩

private noncomputable def pk5807 : Packet EdenMoment.prices 5807 Bundle0725.v7 :=
  witness% EdenMoment.prices 5807 Zone725.valid7 Bundle0725.v7
private theorem check5807 : test 5807 Bundle0725.v7 (EdenMoment.prices 5807) pk5807.result = true := by decide +kernel
theorem ok5807 : Done EdenMoment.prices 5807 := ⟨Bundle0725.v7,pk5807,check5807⟩
theorem ready : Complete prices 5804 5808 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5804) (EdenMoment.single ok5805)) (EdenMoment.merge (EdenMoment.single ok5806) (EdenMoment.single ok5807)))
end TiltSeg1451
#print axioms TiltSeg1451.ready
