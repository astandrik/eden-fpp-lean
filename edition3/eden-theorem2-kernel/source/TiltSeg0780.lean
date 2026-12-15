import TiltDB
import TiltImport
import Zone0390
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0780

private noncomputable def pk3120 : Packet EdenMoment.prices 3120 Bundle0390.v0 :=
  witness% EdenMoment.prices 3120 Zone390.valid0 Bundle0390.v0
private theorem check3120 : test 3120 Bundle0390.v0 (EdenMoment.prices 3120) pk3120.result = true := by decide +kernel
theorem ok3120 : Done EdenMoment.prices 3120 := ⟨Bundle0390.v0,pk3120,check3120⟩

private noncomputable def pk3121 : Packet EdenMoment.prices 3121 Bundle0390.v1 :=
  witness% EdenMoment.prices 3121 Zone390.valid1 Bundle0390.v1
private theorem check3121 : test 3121 Bundle0390.v1 (EdenMoment.prices 3121) pk3121.result = true := by decide +kernel
theorem ok3121 : Done EdenMoment.prices 3121 := ⟨Bundle0390.v1,pk3121,check3121⟩

private noncomputable def pk3122 : Packet EdenMoment.prices 3122 Bundle0390.v2 :=
  witness% EdenMoment.prices 3122 Zone390.valid2 Bundle0390.v2
private theorem check3122 : test 3122 Bundle0390.v2 (EdenMoment.prices 3122) pk3122.result = true := by decide +kernel
theorem ok3122 : Done EdenMoment.prices 3122 := ⟨Bundle0390.v2,pk3122,check3122⟩

private noncomputable def pk3123 : Packet EdenMoment.prices 3123 Bundle0390.v3 :=
  witness% EdenMoment.prices 3123 Zone390.valid3 Bundle0390.v3
private theorem check3123 : test 3123 Bundle0390.v3 (EdenMoment.prices 3123) pk3123.result = true := by decide +kernel
theorem ok3123 : Done EdenMoment.prices 3123 := ⟨Bundle0390.v3,pk3123,check3123⟩
theorem ready : Complete prices 3120 3124 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3120) (EdenMoment.single ok3121)) (EdenMoment.merge (EdenMoment.single ok3122) (EdenMoment.single ok3123)))
end TiltSeg0780
#print axioms TiltSeg0780.ready
