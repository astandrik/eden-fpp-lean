import TiltDB
import TiltImport
import Zone0661
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1323

private noncomputable def pk5292 : Packet EdenMoment.prices 5292 Bundle0661.v4 :=
  witness% EdenMoment.prices 5292 Zone661.valid4 Bundle0661.v4
private theorem check5292 : test 5292 Bundle0661.v4 (EdenMoment.prices 5292) pk5292.result = true := by decide +kernel
theorem ok5292 : Done EdenMoment.prices 5292 := ⟨Bundle0661.v4,pk5292,check5292⟩

private noncomputable def pk5293 : Packet EdenMoment.prices 5293 Bundle0661.v5 :=
  witness% EdenMoment.prices 5293 Zone661.valid5 Bundle0661.v5
private theorem check5293 : test 5293 Bundle0661.v5 (EdenMoment.prices 5293) pk5293.result = true := by decide +kernel
theorem ok5293 : Done EdenMoment.prices 5293 := ⟨Bundle0661.v5,pk5293,check5293⟩

private noncomputable def pk5294 : Packet EdenMoment.prices 5294 Bundle0661.v6 :=
  witness% EdenMoment.prices 5294 Zone661.valid6 Bundle0661.v6
private theorem check5294 : test 5294 Bundle0661.v6 (EdenMoment.prices 5294) pk5294.result = true := by decide +kernel
theorem ok5294 : Done EdenMoment.prices 5294 := ⟨Bundle0661.v6,pk5294,check5294⟩

private noncomputable def pk5295 : Packet EdenMoment.prices 5295 Bundle0661.v7 :=
  witness% EdenMoment.prices 5295 Zone661.valid7 Bundle0661.v7
private theorem check5295 : test 5295 Bundle0661.v7 (EdenMoment.prices 5295) pk5295.result = true := by decide +kernel
theorem ok5295 : Done EdenMoment.prices 5295 := ⟨Bundle0661.v7,pk5295,check5295⟩
theorem ready : Complete prices 5292 5296 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5292) (EdenMoment.single ok5293)) (EdenMoment.merge (EdenMoment.single ok5294) (EdenMoment.single ok5295)))
end TiltSeg1323
#print axioms TiltSeg1323.ready
