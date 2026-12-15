import TiltDB
import TiltImport
import Zone0159
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0319

private noncomputable def pk1276 : Packet EdenMoment.prices 1276 Bundle0159.v4 :=
  witness% EdenMoment.prices 1276 Zone159.valid4 Bundle0159.v4
private theorem check1276 : test 1276 Bundle0159.v4 (EdenMoment.prices 1276) pk1276.result = true := by decide +kernel
theorem ok1276 : Done EdenMoment.prices 1276 := ⟨Bundle0159.v4,pk1276,check1276⟩

private noncomputable def pk1277 : Packet EdenMoment.prices 1277 Bundle0159.v5 :=
  witness% EdenMoment.prices 1277 Zone159.valid5 Bundle0159.v5
private theorem check1277 : test 1277 Bundle0159.v5 (EdenMoment.prices 1277) pk1277.result = true := by decide +kernel
theorem ok1277 : Done EdenMoment.prices 1277 := ⟨Bundle0159.v5,pk1277,check1277⟩

private noncomputable def pk1278 : Packet EdenMoment.prices 1278 Bundle0159.v6 :=
  witness% EdenMoment.prices 1278 Zone159.valid6 Bundle0159.v6
private theorem check1278 : test 1278 Bundle0159.v6 (EdenMoment.prices 1278) pk1278.result = true := by decide +kernel
theorem ok1278 : Done EdenMoment.prices 1278 := ⟨Bundle0159.v6,pk1278,check1278⟩

private noncomputable def pk1279 : Packet EdenMoment.prices 1279 Bundle0159.v7 :=
  witness% EdenMoment.prices 1279 Zone159.valid7 Bundle0159.v7
private theorem check1279 : test 1279 Bundle0159.v7 (EdenMoment.prices 1279) pk1279.result = true := by decide +kernel
theorem ok1279 : Done EdenMoment.prices 1279 := ⟨Bundle0159.v7,pk1279,check1279⟩
theorem ready : Complete prices 1276 1280 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1276) (EdenMoment.single ok1277)) (EdenMoment.merge (EdenMoment.single ok1278) (EdenMoment.single ok1279)))
end TiltSeg0319
#print axioms TiltSeg0319.ready
