import TiltDB
import TiltImport
import Zone0746
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1493

private noncomputable def pk5972 : Packet EdenMoment.prices 5972 Bundle0746.v4 :=
  witness% EdenMoment.prices 5972 Zone746.valid4 Bundle0746.v4
private theorem check5972 : test 5972 Bundle0746.v4 (EdenMoment.prices 5972) pk5972.result = true := by decide +kernel
theorem ok5972 : Done EdenMoment.prices 5972 := ⟨Bundle0746.v4,pk5972,check5972⟩

private noncomputable def pk5973 : Packet EdenMoment.prices 5973 Bundle0746.v5 :=
  witness% EdenMoment.prices 5973 Zone746.valid5 Bundle0746.v5
private theorem check5973 : test 5973 Bundle0746.v5 (EdenMoment.prices 5973) pk5973.result = true := by decide +kernel
theorem ok5973 : Done EdenMoment.prices 5973 := ⟨Bundle0746.v5,pk5973,check5973⟩

private noncomputable def pk5974 : Packet EdenMoment.prices 5974 Bundle0746.v6 :=
  witness% EdenMoment.prices 5974 Zone746.valid6 Bundle0746.v6
private theorem check5974 : test 5974 Bundle0746.v6 (EdenMoment.prices 5974) pk5974.result = true := by decide +kernel
theorem ok5974 : Done EdenMoment.prices 5974 := ⟨Bundle0746.v6,pk5974,check5974⟩

private noncomputable def pk5975 : Packet EdenMoment.prices 5975 Bundle0746.v7 :=
  witness% EdenMoment.prices 5975 Zone746.valid7 Bundle0746.v7
private theorem check5975 : test 5975 Bundle0746.v7 (EdenMoment.prices 5975) pk5975.result = true := by decide +kernel
theorem ok5975 : Done EdenMoment.prices 5975 := ⟨Bundle0746.v7,pk5975,check5975⟩
theorem ready : Complete prices 5972 5976 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5972) (EdenMoment.single ok5973)) (EdenMoment.merge (EdenMoment.single ok5974) (EdenMoment.single ok5975)))
end TiltSeg1493
#print axioms TiltSeg1493.ready
