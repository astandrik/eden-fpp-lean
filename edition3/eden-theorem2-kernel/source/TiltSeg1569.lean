import TiltDB
import TiltImport
import Zone0784
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1569

private noncomputable def pk6276 : Packet EdenMoment.prices 6276 Bundle0784.v4 :=
  witness% EdenMoment.prices 6276 Zone784.valid4 Bundle0784.v4
private theorem check6276 : test 6276 Bundle0784.v4 (EdenMoment.prices 6276) pk6276.result = true := by decide +kernel
theorem ok6276 : Done EdenMoment.prices 6276 := ⟨Bundle0784.v4,pk6276,check6276⟩

private noncomputable def pk6277 : Packet EdenMoment.prices 6277 Bundle0784.v5 :=
  witness% EdenMoment.prices 6277 Zone784.valid5 Bundle0784.v5
private theorem check6277 : test 6277 Bundle0784.v5 (EdenMoment.prices 6277) pk6277.result = true := by decide +kernel
theorem ok6277 : Done EdenMoment.prices 6277 := ⟨Bundle0784.v5,pk6277,check6277⟩

private noncomputable def pk6278 : Packet EdenMoment.prices 6278 Bundle0784.v6 :=
  witness% EdenMoment.prices 6278 Zone784.valid6 Bundle0784.v6
private theorem check6278 : test 6278 Bundle0784.v6 (EdenMoment.prices 6278) pk6278.result = true := by decide +kernel
theorem ok6278 : Done EdenMoment.prices 6278 := ⟨Bundle0784.v6,pk6278,check6278⟩

private noncomputable def pk6279 : Packet EdenMoment.prices 6279 Bundle0784.v7 :=
  witness% EdenMoment.prices 6279 Zone784.valid7 Bundle0784.v7
private theorem check6279 : test 6279 Bundle0784.v7 (EdenMoment.prices 6279) pk6279.result = true := by decide +kernel
theorem ok6279 : Done EdenMoment.prices 6279 := ⟨Bundle0784.v7,pk6279,check6279⟩
theorem ready : Complete prices 6276 6280 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6276) (EdenMoment.single ok6277)) (EdenMoment.merge (EdenMoment.single ok6278) (EdenMoment.single ok6279)))
end TiltSeg1569
#print axioms TiltSeg1569.ready
