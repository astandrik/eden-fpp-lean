import TiltDB
import TiltImport
import Zone0515
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1030

private noncomputable def pk4120 : Packet EdenMoment.prices 4120 Bundle0515.v0 :=
  witness% EdenMoment.prices 4120 Zone515.valid0 Bundle0515.v0
private theorem check4120 : test 4120 Bundle0515.v0 (EdenMoment.prices 4120) pk4120.result = true := by decide +kernel
theorem ok4120 : Done EdenMoment.prices 4120 := ⟨Bundle0515.v0,pk4120,check4120⟩

private noncomputable def pk4121 : Packet EdenMoment.prices 4121 Bundle0515.v1 :=
  witness% EdenMoment.prices 4121 Zone515.valid1 Bundle0515.v1
private theorem check4121 : test 4121 Bundle0515.v1 (EdenMoment.prices 4121) pk4121.result = true := by decide +kernel
theorem ok4121 : Done EdenMoment.prices 4121 := ⟨Bundle0515.v1,pk4121,check4121⟩

private noncomputable def pk4122 : Packet EdenMoment.prices 4122 Bundle0515.v2 :=
  witness% EdenMoment.prices 4122 Zone515.valid2 Bundle0515.v2
private theorem check4122 : test 4122 Bundle0515.v2 (EdenMoment.prices 4122) pk4122.result = true := by decide +kernel
theorem ok4122 : Done EdenMoment.prices 4122 := ⟨Bundle0515.v2,pk4122,check4122⟩

private noncomputable def pk4123 : Packet EdenMoment.prices 4123 Bundle0515.v3 :=
  witness% EdenMoment.prices 4123 Zone515.valid3 Bundle0515.v3
private theorem check4123 : test 4123 Bundle0515.v3 (EdenMoment.prices 4123) pk4123.result = true := by decide +kernel
theorem ok4123 : Done EdenMoment.prices 4123 := ⟨Bundle0515.v3,pk4123,check4123⟩
theorem ready : Complete prices 4120 4124 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4120) (EdenMoment.single ok4121)) (EdenMoment.merge (EdenMoment.single ok4122) (EdenMoment.single ok4123)))
end TiltSeg1030
#print axioms TiltSeg1030.ready
