import TiltDB
import TiltImport
import Zone0182
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0364

private noncomputable def pk1456 : Packet EdenMoment.prices 1456 Bundle0182.v0 :=
  witness% EdenMoment.prices 1456 Zone182.valid0 Bundle0182.v0
private theorem check1456 : test 1456 Bundle0182.v0 (EdenMoment.prices 1456) pk1456.result = true := by decide +kernel
theorem ok1456 : Done EdenMoment.prices 1456 := ⟨Bundle0182.v0,pk1456,check1456⟩

private noncomputable def pk1457 : Packet EdenMoment.prices 1457 Bundle0182.v1 :=
  witness% EdenMoment.prices 1457 Zone182.valid1 Bundle0182.v1
private theorem check1457 : test 1457 Bundle0182.v1 (EdenMoment.prices 1457) pk1457.result = true := by decide +kernel
theorem ok1457 : Done EdenMoment.prices 1457 := ⟨Bundle0182.v1,pk1457,check1457⟩

private noncomputable def pk1458 : Packet EdenMoment.prices 1458 Bundle0182.v2 :=
  witness% EdenMoment.prices 1458 Zone182.valid2 Bundle0182.v2
private theorem check1458 : test 1458 Bundle0182.v2 (EdenMoment.prices 1458) pk1458.result = true := by decide +kernel
theorem ok1458 : Done EdenMoment.prices 1458 := ⟨Bundle0182.v2,pk1458,check1458⟩

private noncomputable def pk1459 : Packet EdenMoment.prices 1459 Bundle0182.v3 :=
  witness% EdenMoment.prices 1459 Zone182.valid3 Bundle0182.v3
private theorem check1459 : test 1459 Bundle0182.v3 (EdenMoment.prices 1459) pk1459.result = true := by decide +kernel
theorem ok1459 : Done EdenMoment.prices 1459 := ⟨Bundle0182.v3,pk1459,check1459⟩
theorem ready : Complete prices 1456 1460 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1456) (EdenMoment.single ok1457)) (EdenMoment.merge (EdenMoment.single ok1458) (EdenMoment.single ok1459)))
end TiltSeg0364
#print axioms TiltSeg0364.ready
