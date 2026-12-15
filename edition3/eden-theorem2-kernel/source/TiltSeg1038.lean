import TiltDB
import TiltImport
import Zone0519
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1038

private noncomputable def pk4152 : Packet EdenMoment.prices 4152 Bundle0519.v0 :=
  witness% EdenMoment.prices 4152 Zone519.valid0 Bundle0519.v0
private theorem check4152 : test 4152 Bundle0519.v0 (EdenMoment.prices 4152) pk4152.result = true := by decide +kernel
theorem ok4152 : Done EdenMoment.prices 4152 := ⟨Bundle0519.v0,pk4152,check4152⟩

private noncomputable def pk4153 : Packet EdenMoment.prices 4153 Bundle0519.v1 :=
  witness% EdenMoment.prices 4153 Zone519.valid1 Bundle0519.v1
private theorem check4153 : test 4153 Bundle0519.v1 (EdenMoment.prices 4153) pk4153.result = true := by decide +kernel
theorem ok4153 : Done EdenMoment.prices 4153 := ⟨Bundle0519.v1,pk4153,check4153⟩

private noncomputable def pk4154 : Packet EdenMoment.prices 4154 Bundle0519.v2 :=
  witness% EdenMoment.prices 4154 Zone519.valid2 Bundle0519.v2
private theorem check4154 : test 4154 Bundle0519.v2 (EdenMoment.prices 4154) pk4154.result = true := by decide +kernel
theorem ok4154 : Done EdenMoment.prices 4154 := ⟨Bundle0519.v2,pk4154,check4154⟩

private noncomputable def pk4155 : Packet EdenMoment.prices 4155 Bundle0519.v3 :=
  witness% EdenMoment.prices 4155 Zone519.valid3 Bundle0519.v3
private theorem check4155 : test 4155 Bundle0519.v3 (EdenMoment.prices 4155) pk4155.result = true := by decide +kernel
theorem ok4155 : Done EdenMoment.prices 4155 := ⟨Bundle0519.v3,pk4155,check4155⟩
theorem ready : Complete prices 4152 4156 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4152) (EdenMoment.single ok4153)) (EdenMoment.merge (EdenMoment.single ok4154) (EdenMoment.single ok4155)))
end TiltSeg1038
#print axioms TiltSeg1038.ready
