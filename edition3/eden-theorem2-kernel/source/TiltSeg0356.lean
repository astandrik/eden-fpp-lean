import TiltDB
import TiltImport
import Zone0178
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0356

private noncomputable def pk1424 : Packet EdenMoment.prices 1424 Bundle0178.v0 :=
  witness% EdenMoment.prices 1424 Zone178.valid0 Bundle0178.v0
private theorem check1424 : test 1424 Bundle0178.v0 (EdenMoment.prices 1424) pk1424.result = true := by decide +kernel
theorem ok1424 : Done EdenMoment.prices 1424 := ⟨Bundle0178.v0,pk1424,check1424⟩

private noncomputable def pk1425 : Packet EdenMoment.prices 1425 Bundle0178.v1 :=
  witness% EdenMoment.prices 1425 Zone178.valid1 Bundle0178.v1
private theorem check1425 : test 1425 Bundle0178.v1 (EdenMoment.prices 1425) pk1425.result = true := by decide +kernel
theorem ok1425 : Done EdenMoment.prices 1425 := ⟨Bundle0178.v1,pk1425,check1425⟩

private noncomputable def pk1426 : Packet EdenMoment.prices 1426 Bundle0178.v2 :=
  witness% EdenMoment.prices 1426 Zone178.valid2 Bundle0178.v2
private theorem check1426 : test 1426 Bundle0178.v2 (EdenMoment.prices 1426) pk1426.result = true := by decide +kernel
theorem ok1426 : Done EdenMoment.prices 1426 := ⟨Bundle0178.v2,pk1426,check1426⟩

private noncomputable def pk1427 : Packet EdenMoment.prices 1427 Bundle0178.v3 :=
  witness% EdenMoment.prices 1427 Zone178.valid3 Bundle0178.v3
private theorem check1427 : test 1427 Bundle0178.v3 (EdenMoment.prices 1427) pk1427.result = true := by decide +kernel
theorem ok1427 : Done EdenMoment.prices 1427 := ⟨Bundle0178.v3,pk1427,check1427⟩
theorem ready : Complete prices 1424 1428 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1424) (EdenMoment.single ok1425)) (EdenMoment.merge (EdenMoment.single ok1426) (EdenMoment.single ok1427)))
end TiltSeg0356
#print axioms TiltSeg0356.ready
