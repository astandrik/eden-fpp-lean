import TiltDB
import TiltImport
import Zone0176
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0352

private noncomputable def pk1408 : Packet EdenMoment.prices 1408 Bundle0176.v0 :=
  witness% EdenMoment.prices 1408 Zone176.valid0 Bundle0176.v0
private theorem check1408 : test 1408 Bundle0176.v0 (EdenMoment.prices 1408) pk1408.result = true := by decide +kernel
theorem ok1408 : Done EdenMoment.prices 1408 := ⟨Bundle0176.v0,pk1408,check1408⟩

private noncomputable def pk1409 : Packet EdenMoment.prices 1409 Bundle0176.v1 :=
  witness% EdenMoment.prices 1409 Zone176.valid1 Bundle0176.v1
private theorem check1409 : test 1409 Bundle0176.v1 (EdenMoment.prices 1409) pk1409.result = true := by decide +kernel
theorem ok1409 : Done EdenMoment.prices 1409 := ⟨Bundle0176.v1,pk1409,check1409⟩

private noncomputable def pk1410 : Packet EdenMoment.prices 1410 Bundle0176.v2 :=
  witness% EdenMoment.prices 1410 Zone176.valid2 Bundle0176.v2
private theorem check1410 : test 1410 Bundle0176.v2 (EdenMoment.prices 1410) pk1410.result = true := by decide +kernel
theorem ok1410 : Done EdenMoment.prices 1410 := ⟨Bundle0176.v2,pk1410,check1410⟩

private noncomputable def pk1411 : Packet EdenMoment.prices 1411 Bundle0176.v3 :=
  witness% EdenMoment.prices 1411 Zone176.valid3 Bundle0176.v3
private theorem check1411 : test 1411 Bundle0176.v3 (EdenMoment.prices 1411) pk1411.result = true := by decide +kernel
theorem ok1411 : Done EdenMoment.prices 1411 := ⟨Bundle0176.v3,pk1411,check1411⟩
theorem ready : Complete prices 1408 1412 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1408) (EdenMoment.single ok1409)) (EdenMoment.merge (EdenMoment.single ok1410) (EdenMoment.single ok1411)))
end TiltSeg0352
#print axioms TiltSeg0352.ready
