import TiltDB
import TiltImport
import Zone0659
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1319

private noncomputable def pk5276 : Packet EdenMoment.prices 5276 Bundle0659.v4 :=
  witness% EdenMoment.prices 5276 Zone659.valid4 Bundle0659.v4
private theorem check5276 : test 5276 Bundle0659.v4 (EdenMoment.prices 5276) pk5276.result = true := by decide +kernel
theorem ok5276 : Done EdenMoment.prices 5276 := ⟨Bundle0659.v4,pk5276,check5276⟩

private noncomputable def pk5277 : Packet EdenMoment.prices 5277 Bundle0659.v5 :=
  witness% EdenMoment.prices 5277 Zone659.valid5 Bundle0659.v5
private theorem check5277 : test 5277 Bundle0659.v5 (EdenMoment.prices 5277) pk5277.result = true := by decide +kernel
theorem ok5277 : Done EdenMoment.prices 5277 := ⟨Bundle0659.v5,pk5277,check5277⟩

private noncomputable def pk5278 : Packet EdenMoment.prices 5278 Bundle0659.v6 :=
  witness% EdenMoment.prices 5278 Zone659.valid6 Bundle0659.v6
private theorem check5278 : test 5278 Bundle0659.v6 (EdenMoment.prices 5278) pk5278.result = true := by decide +kernel
theorem ok5278 : Done EdenMoment.prices 5278 := ⟨Bundle0659.v6,pk5278,check5278⟩

private noncomputable def pk5279 : Packet EdenMoment.prices 5279 Bundle0659.v7 :=
  witness% EdenMoment.prices 5279 Zone659.valid7 Bundle0659.v7
private theorem check5279 : test 5279 Bundle0659.v7 (EdenMoment.prices 5279) pk5279.result = true := by decide +kernel
theorem ok5279 : Done EdenMoment.prices 5279 := ⟨Bundle0659.v7,pk5279,check5279⟩
theorem ready : Complete prices 5276 5280 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5276) (EdenMoment.single ok5277)) (EdenMoment.merge (EdenMoment.single ok5278) (EdenMoment.single ok5279)))
end TiltSeg1319
#print axioms TiltSeg1319.ready
