import TiltDB
import TiltImport
import Zone0115
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0230

private noncomputable def pk920 : Packet EdenMoment.prices 920 Bundle0115.v0 :=
  witness% EdenMoment.prices 920 Zone115.valid0 Bundle0115.v0
private theorem check920 : test 920 Bundle0115.v0 (EdenMoment.prices 920) pk920.result = true := by decide +kernel
theorem ok920 : Done EdenMoment.prices 920 := ⟨Bundle0115.v0,pk920,check920⟩

private noncomputable def pk921 : Packet EdenMoment.prices 921 Bundle0115.v1 :=
  witness% EdenMoment.prices 921 Zone115.valid1 Bundle0115.v1
private theorem check921 : test 921 Bundle0115.v1 (EdenMoment.prices 921) pk921.result = true := by decide +kernel
theorem ok921 : Done EdenMoment.prices 921 := ⟨Bundle0115.v1,pk921,check921⟩

private noncomputable def pk922 : Packet EdenMoment.prices 922 Bundle0115.v2 :=
  witness% EdenMoment.prices 922 Zone115.valid2 Bundle0115.v2
private theorem check922 : test 922 Bundle0115.v2 (EdenMoment.prices 922) pk922.result = true := by decide +kernel
theorem ok922 : Done EdenMoment.prices 922 := ⟨Bundle0115.v2,pk922,check922⟩

private noncomputable def pk923 : Packet EdenMoment.prices 923 Bundle0115.v3 :=
  witness% EdenMoment.prices 923 Zone115.valid3 Bundle0115.v3
private theorem check923 : test 923 Bundle0115.v3 (EdenMoment.prices 923) pk923.result = true := by decide +kernel
theorem ok923 : Done EdenMoment.prices 923 := ⟨Bundle0115.v3,pk923,check923⟩
theorem ready : Complete prices 920 924 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok920) (EdenMoment.single ok921)) (EdenMoment.merge (EdenMoment.single ok922) (EdenMoment.single ok923)))
end TiltSeg0230
#print axioms TiltSeg0230.ready
