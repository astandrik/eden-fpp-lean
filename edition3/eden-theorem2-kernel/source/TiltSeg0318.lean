import TiltDB
import TiltImport
import Zone0159
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0318

private noncomputable def pk1272 : Packet EdenMoment.prices 1272 Bundle0159.v0 :=
  witness% EdenMoment.prices 1272 Zone159.valid0 Bundle0159.v0
private theorem check1272 : test 1272 Bundle0159.v0 (EdenMoment.prices 1272) pk1272.result = true := by decide +kernel
theorem ok1272 : Done EdenMoment.prices 1272 := ⟨Bundle0159.v0,pk1272,check1272⟩

private noncomputable def pk1273 : Packet EdenMoment.prices 1273 Bundle0159.v1 :=
  witness% EdenMoment.prices 1273 Zone159.valid1 Bundle0159.v1
private theorem check1273 : test 1273 Bundle0159.v1 (EdenMoment.prices 1273) pk1273.result = true := by decide +kernel
theorem ok1273 : Done EdenMoment.prices 1273 := ⟨Bundle0159.v1,pk1273,check1273⟩

private noncomputable def pk1274 : Packet EdenMoment.prices 1274 Bundle0159.v2 :=
  witness% EdenMoment.prices 1274 Zone159.valid2 Bundle0159.v2
private theorem check1274 : test 1274 Bundle0159.v2 (EdenMoment.prices 1274) pk1274.result = true := by decide +kernel
theorem ok1274 : Done EdenMoment.prices 1274 := ⟨Bundle0159.v2,pk1274,check1274⟩

private noncomputable def pk1275 : Packet EdenMoment.prices 1275 Bundle0159.v3 :=
  witness% EdenMoment.prices 1275 Zone159.valid3 Bundle0159.v3
private theorem check1275 : test 1275 Bundle0159.v3 (EdenMoment.prices 1275) pk1275.result = true := by decide +kernel
theorem ok1275 : Done EdenMoment.prices 1275 := ⟨Bundle0159.v3,pk1275,check1275⟩
theorem ready : Complete prices 1272 1276 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1272) (EdenMoment.single ok1273)) (EdenMoment.merge (EdenMoment.single ok1274) (EdenMoment.single ok1275)))
end TiltSeg0318
#print axioms TiltSeg0318.ready
