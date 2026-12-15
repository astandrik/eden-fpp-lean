import TiltDB
import TiltImport
import Zone0534
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1069

private noncomputable def pk4276 : Packet EdenMoment.prices 4276 Bundle0534.v4 :=
  witness% EdenMoment.prices 4276 Zone534.valid4 Bundle0534.v4
private theorem check4276 : test 4276 Bundle0534.v4 (EdenMoment.prices 4276) pk4276.result = true := by decide +kernel
theorem ok4276 : Done EdenMoment.prices 4276 := ⟨Bundle0534.v4,pk4276,check4276⟩

private noncomputable def pk4277 : Packet EdenMoment.prices 4277 Bundle0534.v5 :=
  witness% EdenMoment.prices 4277 Zone534.valid5 Bundle0534.v5
private theorem check4277 : test 4277 Bundle0534.v5 (EdenMoment.prices 4277) pk4277.result = true := by decide +kernel
theorem ok4277 : Done EdenMoment.prices 4277 := ⟨Bundle0534.v5,pk4277,check4277⟩

private noncomputable def pk4278 : Packet EdenMoment.prices 4278 Bundle0534.v6 :=
  witness% EdenMoment.prices 4278 Zone534.valid6 Bundle0534.v6
private theorem check4278 : test 4278 Bundle0534.v6 (EdenMoment.prices 4278) pk4278.result = true := by decide +kernel
theorem ok4278 : Done EdenMoment.prices 4278 := ⟨Bundle0534.v6,pk4278,check4278⟩

private noncomputable def pk4279 : Packet EdenMoment.prices 4279 Bundle0534.v7 :=
  witness% EdenMoment.prices 4279 Zone534.valid7 Bundle0534.v7
private theorem check4279 : test 4279 Bundle0534.v7 (EdenMoment.prices 4279) pk4279.result = true := by decide +kernel
theorem ok4279 : Done EdenMoment.prices 4279 := ⟨Bundle0534.v7,pk4279,check4279⟩
theorem ready : Complete prices 4276 4280 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4276) (EdenMoment.single ok4277)) (EdenMoment.merge (EdenMoment.single ok4278) (EdenMoment.single ok4279)))
end TiltSeg1069
#print axioms TiltSeg1069.ready
