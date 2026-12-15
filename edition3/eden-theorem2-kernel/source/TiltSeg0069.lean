import TiltDB
import TiltImport
import Zone0034
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0069

private noncomputable def pk276 : Packet EdenMoment.prices 276 Bundle0034.v4 :=
  witness% EdenMoment.prices 276 Zone34.valid4 Bundle0034.v4
private theorem check276 : test 276 Bundle0034.v4 (EdenMoment.prices 276) pk276.result = true := by decide +kernel
theorem ok276 : Done EdenMoment.prices 276 := ⟨Bundle0034.v4,pk276,check276⟩

private noncomputable def pk277 : Packet EdenMoment.prices 277 Bundle0034.v5 :=
  witness% EdenMoment.prices 277 Zone34.valid5 Bundle0034.v5
private theorem check277 : test 277 Bundle0034.v5 (EdenMoment.prices 277) pk277.result = true := by decide +kernel
theorem ok277 : Done EdenMoment.prices 277 := ⟨Bundle0034.v5,pk277,check277⟩

private noncomputable def pk278 : Packet EdenMoment.prices 278 Bundle0034.v6 :=
  witness% EdenMoment.prices 278 Zone34.valid6 Bundle0034.v6
private theorem check278 : test 278 Bundle0034.v6 (EdenMoment.prices 278) pk278.result = true := by decide +kernel
theorem ok278 : Done EdenMoment.prices 278 := ⟨Bundle0034.v6,pk278,check278⟩

private noncomputable def pk279 : Packet EdenMoment.prices 279 Bundle0034.v7 :=
  witness% EdenMoment.prices 279 Zone34.valid7 Bundle0034.v7
private theorem check279 : test 279 Bundle0034.v7 (EdenMoment.prices 279) pk279.result = true := by decide +kernel
theorem ok279 : Done EdenMoment.prices 279 := ⟨Bundle0034.v7,pk279,check279⟩
theorem ready : Complete prices 276 280 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok276) (EdenMoment.single ok277)) (EdenMoment.merge (EdenMoment.single ok278) (EdenMoment.single ok279)))
end TiltSeg0069
#print axioms TiltSeg0069.ready
