import TiltDB
import TiltImport
import Zone0008
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0016

private noncomputable def pk64 : Packet EdenMoment.prices 64 Bundle0008.v0 :=
  witness% EdenMoment.prices 64 Zone8.valid0 Bundle0008.v0
private theorem check64 : test 64 Bundle0008.v0 (EdenMoment.prices 64) pk64.result = true := by decide +kernel
theorem ok64 : Done EdenMoment.prices 64 := ⟨Bundle0008.v0,pk64,check64⟩

private noncomputable def pk65 : Packet EdenMoment.prices 65 Bundle0008.v1 :=
  witness% EdenMoment.prices 65 Zone8.valid1 Bundle0008.v1
private theorem check65 : test 65 Bundle0008.v1 (EdenMoment.prices 65) pk65.result = true := by decide +kernel
theorem ok65 : Done EdenMoment.prices 65 := ⟨Bundle0008.v1,pk65,check65⟩

private noncomputable def pk66 : Packet EdenMoment.prices 66 Bundle0008.v2 :=
  witness% EdenMoment.prices 66 Zone8.valid2 Bundle0008.v2
private theorem check66 : test 66 Bundle0008.v2 (EdenMoment.prices 66) pk66.result = true := by decide +kernel
theorem ok66 : Done EdenMoment.prices 66 := ⟨Bundle0008.v2,pk66,check66⟩

private noncomputable def pk67 : Packet EdenMoment.prices 67 Bundle0008.v3 :=
  witness% EdenMoment.prices 67 Zone8.valid3 Bundle0008.v3
private theorem check67 : test 67 Bundle0008.v3 (EdenMoment.prices 67) pk67.result = true := by decide +kernel
theorem ok67 : Done EdenMoment.prices 67 := ⟨Bundle0008.v3,pk67,check67⟩
theorem ready : Complete prices 64 68 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok64) (EdenMoment.single ok65)) (EdenMoment.merge (EdenMoment.single ok66) (EdenMoment.single ok67)))
end TiltSeg0016
#print axioms TiltSeg0016.ready
