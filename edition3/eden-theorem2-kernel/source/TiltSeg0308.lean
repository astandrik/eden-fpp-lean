import TiltDB
import TiltImport
import Zone0154
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0308

private noncomputable def pk1232 : Packet EdenMoment.prices 1232 Bundle0154.v0 :=
  witness% EdenMoment.prices 1232 Zone154.valid0 Bundle0154.v0
private theorem check1232 : test 1232 Bundle0154.v0 (EdenMoment.prices 1232) pk1232.result = true := by decide +kernel
theorem ok1232 : Done EdenMoment.prices 1232 := ⟨Bundle0154.v0,pk1232,check1232⟩

private noncomputable def pk1233 : Packet EdenMoment.prices 1233 Bundle0154.v1 :=
  witness% EdenMoment.prices 1233 Zone154.valid1 Bundle0154.v1
private theorem check1233 : test 1233 Bundle0154.v1 (EdenMoment.prices 1233) pk1233.result = true := by decide +kernel
theorem ok1233 : Done EdenMoment.prices 1233 := ⟨Bundle0154.v1,pk1233,check1233⟩

private noncomputable def pk1234 : Packet EdenMoment.prices 1234 Bundle0154.v2 :=
  witness% EdenMoment.prices 1234 Zone154.valid2 Bundle0154.v2
private theorem check1234 : test 1234 Bundle0154.v2 (EdenMoment.prices 1234) pk1234.result = true := by decide +kernel
theorem ok1234 : Done EdenMoment.prices 1234 := ⟨Bundle0154.v2,pk1234,check1234⟩

private noncomputable def pk1235 : Packet EdenMoment.prices 1235 Bundle0154.v3 :=
  witness% EdenMoment.prices 1235 Zone154.valid3 Bundle0154.v3
private theorem check1235 : test 1235 Bundle0154.v3 (EdenMoment.prices 1235) pk1235.result = true := by decide +kernel
theorem ok1235 : Done EdenMoment.prices 1235 := ⟨Bundle0154.v3,pk1235,check1235⟩
theorem ready : Complete prices 1232 1236 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1232) (EdenMoment.single ok1233)) (EdenMoment.merge (EdenMoment.single ok1234) (EdenMoment.single ok1235)))
end TiltSeg0308
#print axioms TiltSeg0308.ready
