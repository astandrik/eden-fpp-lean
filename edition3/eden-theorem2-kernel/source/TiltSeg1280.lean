import TiltDB
import TiltImport
import Zone0640
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1280

private noncomputable def pk5120 : Packet EdenMoment.prices 5120 Bundle0640.v0 :=
  witness% EdenMoment.prices 5120 Zone640.valid0 Bundle0640.v0
private theorem check5120 : test 5120 Bundle0640.v0 (EdenMoment.prices 5120) pk5120.result = true := by decide +kernel
theorem ok5120 : Done EdenMoment.prices 5120 := ⟨Bundle0640.v0,pk5120,check5120⟩

private noncomputable def pk5121 : Packet EdenMoment.prices 5121 Bundle0640.v1 :=
  witness% EdenMoment.prices 5121 Zone640.valid1 Bundle0640.v1
private theorem check5121 : test 5121 Bundle0640.v1 (EdenMoment.prices 5121) pk5121.result = true := by decide +kernel
theorem ok5121 : Done EdenMoment.prices 5121 := ⟨Bundle0640.v1,pk5121,check5121⟩

private noncomputable def pk5122 : Packet EdenMoment.prices 5122 Bundle0640.v2 :=
  witness% EdenMoment.prices 5122 Zone640.valid2 Bundle0640.v2
private theorem check5122 : test 5122 Bundle0640.v2 (EdenMoment.prices 5122) pk5122.result = true := by decide +kernel
theorem ok5122 : Done EdenMoment.prices 5122 := ⟨Bundle0640.v2,pk5122,check5122⟩

private noncomputable def pk5123 : Packet EdenMoment.prices 5123 Bundle0640.v3 :=
  witness% EdenMoment.prices 5123 Zone640.valid3 Bundle0640.v3
private theorem check5123 : test 5123 Bundle0640.v3 (EdenMoment.prices 5123) pk5123.result = true := by decide +kernel
theorem ok5123 : Done EdenMoment.prices 5123 := ⟨Bundle0640.v3,pk5123,check5123⟩
theorem ready : Complete prices 5120 5124 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5120) (EdenMoment.single ok5121)) (EdenMoment.merge (EdenMoment.single ok5122) (EdenMoment.single ok5123)))
end TiltSeg1280
#print axioms TiltSeg1280.ready
