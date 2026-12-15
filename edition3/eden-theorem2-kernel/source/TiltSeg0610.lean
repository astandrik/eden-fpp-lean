import TiltDB
import TiltImport
import Zone0305
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0610

private noncomputable def pk2440 : Packet EdenMoment.prices 2440 Bundle0305.v0 :=
  witness% EdenMoment.prices 2440 Zone305.valid0 Bundle0305.v0
private theorem check2440 : test 2440 Bundle0305.v0 (EdenMoment.prices 2440) pk2440.result = true := by decide +kernel
theorem ok2440 : Done EdenMoment.prices 2440 := ⟨Bundle0305.v0,pk2440,check2440⟩

private noncomputable def pk2441 : Packet EdenMoment.prices 2441 Bundle0305.v1 :=
  witness% EdenMoment.prices 2441 Zone305.valid1 Bundle0305.v1
private theorem check2441 : test 2441 Bundle0305.v1 (EdenMoment.prices 2441) pk2441.result = true := by decide +kernel
theorem ok2441 : Done EdenMoment.prices 2441 := ⟨Bundle0305.v1,pk2441,check2441⟩

private noncomputable def pk2442 : Packet EdenMoment.prices 2442 Bundle0305.v2 :=
  witness% EdenMoment.prices 2442 Zone305.valid2 Bundle0305.v2
private theorem check2442 : test 2442 Bundle0305.v2 (EdenMoment.prices 2442) pk2442.result = true := by decide +kernel
theorem ok2442 : Done EdenMoment.prices 2442 := ⟨Bundle0305.v2,pk2442,check2442⟩

private noncomputable def pk2443 : Packet EdenMoment.prices 2443 Bundle0305.v3 :=
  witness% EdenMoment.prices 2443 Zone305.valid3 Bundle0305.v3
private theorem check2443 : test 2443 Bundle0305.v3 (EdenMoment.prices 2443) pk2443.result = true := by decide +kernel
theorem ok2443 : Done EdenMoment.prices 2443 := ⟨Bundle0305.v3,pk2443,check2443⟩
theorem ready : Complete prices 2440 2444 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2440) (EdenMoment.single ok2441)) (EdenMoment.merge (EdenMoment.single ok2442) (EdenMoment.single ok2443)))
end TiltSeg0610
#print axioms TiltSeg0610.ready
