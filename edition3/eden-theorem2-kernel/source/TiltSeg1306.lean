import TiltDB
import TiltImport
import Zone0653
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1306

private noncomputable def pk5224 : Packet EdenMoment.prices 5224 Bundle0653.v0 :=
  witness% EdenMoment.prices 5224 Zone653.valid0 Bundle0653.v0
private theorem check5224 : test 5224 Bundle0653.v0 (EdenMoment.prices 5224) pk5224.result = true := by decide +kernel
theorem ok5224 : Done EdenMoment.prices 5224 := ⟨Bundle0653.v0,pk5224,check5224⟩

private noncomputable def pk5225 : Packet EdenMoment.prices 5225 Bundle0653.v1 :=
  witness% EdenMoment.prices 5225 Zone653.valid1 Bundle0653.v1
private theorem check5225 : test 5225 Bundle0653.v1 (EdenMoment.prices 5225) pk5225.result = true := by decide +kernel
theorem ok5225 : Done EdenMoment.prices 5225 := ⟨Bundle0653.v1,pk5225,check5225⟩

private noncomputable def pk5226 : Packet EdenMoment.prices 5226 Bundle0653.v2 :=
  witness% EdenMoment.prices 5226 Zone653.valid2 Bundle0653.v2
private theorem check5226 : test 5226 Bundle0653.v2 (EdenMoment.prices 5226) pk5226.result = true := by decide +kernel
theorem ok5226 : Done EdenMoment.prices 5226 := ⟨Bundle0653.v2,pk5226,check5226⟩

private noncomputable def pk5227 : Packet EdenMoment.prices 5227 Bundle0653.v3 :=
  witness% EdenMoment.prices 5227 Zone653.valid3 Bundle0653.v3
private theorem check5227 : test 5227 Bundle0653.v3 (EdenMoment.prices 5227) pk5227.result = true := by decide +kernel
theorem ok5227 : Done EdenMoment.prices 5227 := ⟨Bundle0653.v3,pk5227,check5227⟩
theorem ready : Complete prices 5224 5228 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5224) (EdenMoment.single ok5225)) (EdenMoment.merge (EdenMoment.single ok5226) (EdenMoment.single ok5227)))
end TiltSeg1306
#print axioms TiltSeg1306.ready
