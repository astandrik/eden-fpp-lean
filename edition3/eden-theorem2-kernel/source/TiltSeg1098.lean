import TiltDB
import TiltImport
import Zone0549
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1098

private noncomputable def pk4392 : Packet EdenMoment.prices 4392 Bundle0549.v0 :=
  witness% EdenMoment.prices 4392 Zone549.valid0 Bundle0549.v0
private theorem check4392 : test 4392 Bundle0549.v0 (EdenMoment.prices 4392) pk4392.result = true := by decide +kernel
theorem ok4392 : Done EdenMoment.prices 4392 := ⟨Bundle0549.v0,pk4392,check4392⟩

private noncomputable def pk4393 : Packet EdenMoment.prices 4393 Bundle0549.v1 :=
  witness% EdenMoment.prices 4393 Zone549.valid1 Bundle0549.v1
private theorem check4393 : test 4393 Bundle0549.v1 (EdenMoment.prices 4393) pk4393.result = true := by decide +kernel
theorem ok4393 : Done EdenMoment.prices 4393 := ⟨Bundle0549.v1,pk4393,check4393⟩

private noncomputable def pk4394 : Packet EdenMoment.prices 4394 Bundle0549.v2 :=
  witness% EdenMoment.prices 4394 Zone549.valid2 Bundle0549.v2
private theorem check4394 : test 4394 Bundle0549.v2 (EdenMoment.prices 4394) pk4394.result = true := by decide +kernel
theorem ok4394 : Done EdenMoment.prices 4394 := ⟨Bundle0549.v2,pk4394,check4394⟩

private noncomputable def pk4395 : Packet EdenMoment.prices 4395 Bundle0549.v3 :=
  witness% EdenMoment.prices 4395 Zone549.valid3 Bundle0549.v3
private theorem check4395 : test 4395 Bundle0549.v3 (EdenMoment.prices 4395) pk4395.result = true := by decide +kernel
theorem ok4395 : Done EdenMoment.prices 4395 := ⟨Bundle0549.v3,pk4395,check4395⟩
theorem ready : Complete prices 4392 4396 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4392) (EdenMoment.single ok4393)) (EdenMoment.merge (EdenMoment.single ok4394) (EdenMoment.single ok4395)))
end TiltSeg1098
#print axioms TiltSeg1098.ready
