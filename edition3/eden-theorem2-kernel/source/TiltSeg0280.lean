import TiltDB
import TiltImport
import Zone0140
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0280

private noncomputable def pk1120 : Packet EdenMoment.prices 1120 Bundle0140.v0 :=
  witness% EdenMoment.prices 1120 Zone140.valid0 Bundle0140.v0
private theorem check1120 : test 1120 Bundle0140.v0 (EdenMoment.prices 1120) pk1120.result = true := by decide +kernel
theorem ok1120 : Done EdenMoment.prices 1120 := ⟨Bundle0140.v0,pk1120,check1120⟩

private noncomputable def pk1121 : Packet EdenMoment.prices 1121 Bundle0140.v1 :=
  witness% EdenMoment.prices 1121 Zone140.valid1 Bundle0140.v1
private theorem check1121 : test 1121 Bundle0140.v1 (EdenMoment.prices 1121) pk1121.result = true := by decide +kernel
theorem ok1121 : Done EdenMoment.prices 1121 := ⟨Bundle0140.v1,pk1121,check1121⟩

private noncomputable def pk1122 : Packet EdenMoment.prices 1122 Bundle0140.v2 :=
  witness% EdenMoment.prices 1122 Zone140.valid2 Bundle0140.v2
private theorem check1122 : test 1122 Bundle0140.v2 (EdenMoment.prices 1122) pk1122.result = true := by decide +kernel
theorem ok1122 : Done EdenMoment.prices 1122 := ⟨Bundle0140.v2,pk1122,check1122⟩

private noncomputable def pk1123 : Packet EdenMoment.prices 1123 Bundle0140.v3 :=
  witness% EdenMoment.prices 1123 Zone140.valid3 Bundle0140.v3
private theorem check1123 : test 1123 Bundle0140.v3 (EdenMoment.prices 1123) pk1123.result = true := by decide +kernel
theorem ok1123 : Done EdenMoment.prices 1123 := ⟨Bundle0140.v3,pk1123,check1123⟩
theorem ready : Complete prices 1120 1124 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1120) (EdenMoment.single ok1121)) (EdenMoment.merge (EdenMoment.single ok1122) (EdenMoment.single ok1123)))
end TiltSeg0280
#print axioms TiltSeg0280.ready
