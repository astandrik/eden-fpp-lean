import TiltDB
import TiltImport
import Zone0650
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1301

private noncomputable def pk5204 : Packet EdenMoment.prices 5204 Bundle0650.v4 :=
  witness% EdenMoment.prices 5204 Zone650.valid4 Bundle0650.v4
private theorem check5204 : test 5204 Bundle0650.v4 (EdenMoment.prices 5204) pk5204.result = true := by decide +kernel
theorem ok5204 : Done EdenMoment.prices 5204 := ⟨Bundle0650.v4,pk5204,check5204⟩

private noncomputable def pk5205 : Packet EdenMoment.prices 5205 Bundle0650.v5 :=
  witness% EdenMoment.prices 5205 Zone650.valid5 Bundle0650.v5
private theorem check5205 : test 5205 Bundle0650.v5 (EdenMoment.prices 5205) pk5205.result = true := by decide +kernel
theorem ok5205 : Done EdenMoment.prices 5205 := ⟨Bundle0650.v5,pk5205,check5205⟩

private noncomputable def pk5206 : Packet EdenMoment.prices 5206 Bundle0650.v6 :=
  witness% EdenMoment.prices 5206 Zone650.valid6 Bundle0650.v6
private theorem check5206 : test 5206 Bundle0650.v6 (EdenMoment.prices 5206) pk5206.result = true := by decide +kernel
theorem ok5206 : Done EdenMoment.prices 5206 := ⟨Bundle0650.v6,pk5206,check5206⟩

private noncomputable def pk5207 : Packet EdenMoment.prices 5207 Bundle0650.v7 :=
  witness% EdenMoment.prices 5207 Zone650.valid7 Bundle0650.v7
private theorem check5207 : test 5207 Bundle0650.v7 (EdenMoment.prices 5207) pk5207.result = true := by decide +kernel
theorem ok5207 : Done EdenMoment.prices 5207 := ⟨Bundle0650.v7,pk5207,check5207⟩
theorem ready : Complete prices 5204 5208 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5204) (EdenMoment.single ok5205)) (EdenMoment.merge (EdenMoment.single ok5206) (EdenMoment.single ok5207)))
end TiltSeg1301
#print axioms TiltSeg1301.ready
