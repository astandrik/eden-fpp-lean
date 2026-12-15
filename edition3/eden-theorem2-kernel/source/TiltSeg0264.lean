import TiltDB
import TiltImport
import Zone0132
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0264

private noncomputable def pk1056 : Packet EdenMoment.prices 1056 Bundle0132.v0 :=
  witness% EdenMoment.prices 1056 Zone132.valid0 Bundle0132.v0
private theorem check1056 : test 1056 Bundle0132.v0 (EdenMoment.prices 1056) pk1056.result = true := by decide +kernel
theorem ok1056 : Done EdenMoment.prices 1056 := ⟨Bundle0132.v0,pk1056,check1056⟩

private noncomputable def pk1057 : Packet EdenMoment.prices 1057 Bundle0132.v1 :=
  witness% EdenMoment.prices 1057 Zone132.valid1 Bundle0132.v1
private theorem check1057 : test 1057 Bundle0132.v1 (EdenMoment.prices 1057) pk1057.result = true := by decide +kernel
theorem ok1057 : Done EdenMoment.prices 1057 := ⟨Bundle0132.v1,pk1057,check1057⟩

private noncomputable def pk1058 : Packet EdenMoment.prices 1058 Bundle0132.v2 :=
  witness% EdenMoment.prices 1058 Zone132.valid2 Bundle0132.v2
private theorem check1058 : test 1058 Bundle0132.v2 (EdenMoment.prices 1058) pk1058.result = true := by decide +kernel
theorem ok1058 : Done EdenMoment.prices 1058 := ⟨Bundle0132.v2,pk1058,check1058⟩

private noncomputable def pk1059 : Packet EdenMoment.prices 1059 Bundle0132.v3 :=
  witness% EdenMoment.prices 1059 Zone132.valid3 Bundle0132.v3
private theorem check1059 : test 1059 Bundle0132.v3 (EdenMoment.prices 1059) pk1059.result = true := by decide +kernel
theorem ok1059 : Done EdenMoment.prices 1059 := ⟨Bundle0132.v3,pk1059,check1059⟩
theorem ready : Complete prices 1056 1060 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1056) (EdenMoment.single ok1057)) (EdenMoment.merge (EdenMoment.single ok1058) (EdenMoment.single ok1059)))
end TiltSeg0264
#print axioms TiltSeg0264.ready
