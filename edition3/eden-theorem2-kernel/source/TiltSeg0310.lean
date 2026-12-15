import TiltDB
import TiltImport
import Zone0155
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0310

private noncomputable def pk1240 : Packet EdenMoment.prices 1240 Bundle0155.v0 :=
  witness% EdenMoment.prices 1240 Zone155.valid0 Bundle0155.v0
private theorem check1240 : test 1240 Bundle0155.v0 (EdenMoment.prices 1240) pk1240.result = true := by decide +kernel
theorem ok1240 : Done EdenMoment.prices 1240 := ⟨Bundle0155.v0,pk1240,check1240⟩

private noncomputable def pk1241 : Packet EdenMoment.prices 1241 Bundle0155.v1 :=
  witness% EdenMoment.prices 1241 Zone155.valid1 Bundle0155.v1
private theorem check1241 : test 1241 Bundle0155.v1 (EdenMoment.prices 1241) pk1241.result = true := by decide +kernel
theorem ok1241 : Done EdenMoment.prices 1241 := ⟨Bundle0155.v1,pk1241,check1241⟩

private noncomputable def pk1242 : Packet EdenMoment.prices 1242 Bundle0155.v2 :=
  witness% EdenMoment.prices 1242 Zone155.valid2 Bundle0155.v2
private theorem check1242 : test 1242 Bundle0155.v2 (EdenMoment.prices 1242) pk1242.result = true := by decide +kernel
theorem ok1242 : Done EdenMoment.prices 1242 := ⟨Bundle0155.v2,pk1242,check1242⟩

private noncomputable def pk1243 : Packet EdenMoment.prices 1243 Bundle0155.v3 :=
  witness% EdenMoment.prices 1243 Zone155.valid3 Bundle0155.v3
private theorem check1243 : test 1243 Bundle0155.v3 (EdenMoment.prices 1243) pk1243.result = true := by decide +kernel
theorem ok1243 : Done EdenMoment.prices 1243 := ⟨Bundle0155.v3,pk1243,check1243⟩
theorem ready : Complete prices 1240 1244 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1240) (EdenMoment.single ok1241)) (EdenMoment.merge (EdenMoment.single ok1242) (EdenMoment.single ok1243)))
end TiltSeg0310
#print axioms TiltSeg0310.ready
