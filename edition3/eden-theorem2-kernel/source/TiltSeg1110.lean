import TiltDB
import TiltImport
import Zone0555
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1110

private noncomputable def pk4440 : Packet EdenMoment.prices 4440 Bundle0555.v0 :=
  witness% EdenMoment.prices 4440 Zone555.valid0 Bundle0555.v0
private theorem check4440 : test 4440 Bundle0555.v0 (EdenMoment.prices 4440) pk4440.result = true := by decide +kernel
theorem ok4440 : Done EdenMoment.prices 4440 := ⟨Bundle0555.v0,pk4440,check4440⟩

private noncomputable def pk4441 : Packet EdenMoment.prices 4441 Bundle0555.v1 :=
  witness% EdenMoment.prices 4441 Zone555.valid1 Bundle0555.v1
private theorem check4441 : test 4441 Bundle0555.v1 (EdenMoment.prices 4441) pk4441.result = true := by decide +kernel
theorem ok4441 : Done EdenMoment.prices 4441 := ⟨Bundle0555.v1,pk4441,check4441⟩

private noncomputable def pk4442 : Packet EdenMoment.prices 4442 Bundle0555.v2 :=
  witness% EdenMoment.prices 4442 Zone555.valid2 Bundle0555.v2
private theorem check4442 : test 4442 Bundle0555.v2 (EdenMoment.prices 4442) pk4442.result = true := by decide +kernel
theorem ok4442 : Done EdenMoment.prices 4442 := ⟨Bundle0555.v2,pk4442,check4442⟩

private noncomputable def pk4443 : Packet EdenMoment.prices 4443 Bundle0555.v3 :=
  witness% EdenMoment.prices 4443 Zone555.valid3 Bundle0555.v3
private theorem check4443 : test 4443 Bundle0555.v3 (EdenMoment.prices 4443) pk4443.result = true := by decide +kernel
theorem ok4443 : Done EdenMoment.prices 4443 := ⟨Bundle0555.v3,pk4443,check4443⟩
theorem ready : Complete prices 4440 4444 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4440) (EdenMoment.single ok4441)) (EdenMoment.merge (EdenMoment.single ok4442) (EdenMoment.single ok4443)))
end TiltSeg1110
#print axioms TiltSeg1110.ready
