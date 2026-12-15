import TiltDB
import TiltImport
import Zone0706
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1413

private noncomputable def pk5652 : Packet EdenMoment.prices 5652 Bundle0706.v4 :=
  witness% EdenMoment.prices 5652 Zone706.valid4 Bundle0706.v4
private theorem check5652 : test 5652 Bundle0706.v4 (EdenMoment.prices 5652) pk5652.result = true := by decide +kernel
theorem ok5652 : Done EdenMoment.prices 5652 := ⟨Bundle0706.v4,pk5652,check5652⟩

private noncomputable def pk5653 : Packet EdenMoment.prices 5653 Bundle0706.v5 :=
  witness% EdenMoment.prices 5653 Zone706.valid5 Bundle0706.v5
private theorem check5653 : test 5653 Bundle0706.v5 (EdenMoment.prices 5653) pk5653.result = true := by decide +kernel
theorem ok5653 : Done EdenMoment.prices 5653 := ⟨Bundle0706.v5,pk5653,check5653⟩

private noncomputable def pk5654 : Packet EdenMoment.prices 5654 Bundle0706.v6 :=
  witness% EdenMoment.prices 5654 Zone706.valid6 Bundle0706.v6
private theorem check5654 : test 5654 Bundle0706.v6 (EdenMoment.prices 5654) pk5654.result = true := by decide +kernel
theorem ok5654 : Done EdenMoment.prices 5654 := ⟨Bundle0706.v6,pk5654,check5654⟩

private noncomputable def pk5655 : Packet EdenMoment.prices 5655 Bundle0706.v7 :=
  witness% EdenMoment.prices 5655 Zone706.valid7 Bundle0706.v7
private theorem check5655 : test 5655 Bundle0706.v7 (EdenMoment.prices 5655) pk5655.result = true := by decide +kernel
theorem ok5655 : Done EdenMoment.prices 5655 := ⟨Bundle0706.v7,pk5655,check5655⟩
theorem ready : Complete prices 5652 5656 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5652) (EdenMoment.single ok5653)) (EdenMoment.merge (EdenMoment.single ok5654) (EdenMoment.single ok5655)))
end TiltSeg1413
#print axioms TiltSeg1413.ready
