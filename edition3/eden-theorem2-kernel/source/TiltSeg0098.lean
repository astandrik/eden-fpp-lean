import TiltDB
import TiltImport
import Zone0049
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0098

private noncomputable def pk392 : Packet EdenMoment.prices 392 Bundle0049.v0 :=
  witness% EdenMoment.prices 392 Zone49.valid0 Bundle0049.v0
private theorem check392 : test 392 Bundle0049.v0 (EdenMoment.prices 392) pk392.result = true := by decide +kernel
theorem ok392 : Done EdenMoment.prices 392 := ⟨Bundle0049.v0,pk392,check392⟩

private noncomputable def pk393 : Packet EdenMoment.prices 393 Bundle0049.v1 :=
  witness% EdenMoment.prices 393 Zone49.valid1 Bundle0049.v1
private theorem check393 : test 393 Bundle0049.v1 (EdenMoment.prices 393) pk393.result = true := by decide +kernel
theorem ok393 : Done EdenMoment.prices 393 := ⟨Bundle0049.v1,pk393,check393⟩

private noncomputable def pk394 : Packet EdenMoment.prices 394 Bundle0049.v2 :=
  witness% EdenMoment.prices 394 Zone49.valid2 Bundle0049.v2
private theorem check394 : test 394 Bundle0049.v2 (EdenMoment.prices 394) pk394.result = true := by decide +kernel
theorem ok394 : Done EdenMoment.prices 394 := ⟨Bundle0049.v2,pk394,check394⟩

private noncomputable def pk395 : Packet EdenMoment.prices 395 Bundle0049.v3 :=
  witness% EdenMoment.prices 395 Zone49.valid3 Bundle0049.v3
private theorem check395 : test 395 Bundle0049.v3 (EdenMoment.prices 395) pk395.result = true := by decide +kernel
theorem ok395 : Done EdenMoment.prices 395 := ⟨Bundle0049.v3,pk395,check395⟩
theorem ready : Complete prices 392 396 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok392) (EdenMoment.single ok393)) (EdenMoment.merge (EdenMoment.single ok394) (EdenMoment.single ok395)))
end TiltSeg0098
#print axioms TiltSeg0098.ready
