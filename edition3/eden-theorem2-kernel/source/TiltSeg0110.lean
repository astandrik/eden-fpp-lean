import TiltDB
import TiltImport
import Zone0055
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0110

private noncomputable def pk440 : Packet EdenMoment.prices 440 Bundle0055.v0 :=
  witness% EdenMoment.prices 440 Zone55.valid0 Bundle0055.v0
private theorem check440 : test 440 Bundle0055.v0 (EdenMoment.prices 440) pk440.result = true := by decide +kernel
theorem ok440 : Done EdenMoment.prices 440 := ⟨Bundle0055.v0,pk440,check440⟩

private noncomputable def pk441 : Packet EdenMoment.prices 441 Bundle0055.v1 :=
  witness% EdenMoment.prices 441 Zone55.valid1 Bundle0055.v1
private theorem check441 : test 441 Bundle0055.v1 (EdenMoment.prices 441) pk441.result = true := by decide +kernel
theorem ok441 : Done EdenMoment.prices 441 := ⟨Bundle0055.v1,pk441,check441⟩

private noncomputable def pk442 : Packet EdenMoment.prices 442 Bundle0055.v2 :=
  witness% EdenMoment.prices 442 Zone55.valid2 Bundle0055.v2
private theorem check442 : test 442 Bundle0055.v2 (EdenMoment.prices 442) pk442.result = true := by decide +kernel
theorem ok442 : Done EdenMoment.prices 442 := ⟨Bundle0055.v2,pk442,check442⟩

private noncomputable def pk443 : Packet EdenMoment.prices 443 Bundle0055.v3 :=
  witness% EdenMoment.prices 443 Zone55.valid3 Bundle0055.v3
private theorem check443 : test 443 Bundle0055.v3 (EdenMoment.prices 443) pk443.result = true := by decide +kernel
theorem ok443 : Done EdenMoment.prices 443 := ⟨Bundle0055.v3,pk443,check443⟩
theorem ready : Complete prices 440 444 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok440) (EdenMoment.single ok441)) (EdenMoment.merge (EdenMoment.single ok442) (EdenMoment.single ok443)))
end TiltSeg0110
#print axioms TiltSeg0110.ready
