import TiltDB
import TiltImport
import Zone0561
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1122

private noncomputable def pk4488 : Packet EdenMoment.prices 4488 Bundle0561.v0 :=
  witness% EdenMoment.prices 4488 Zone561.valid0 Bundle0561.v0
private theorem check4488 : test 4488 Bundle0561.v0 (EdenMoment.prices 4488) pk4488.result = true := by decide +kernel
theorem ok4488 : Done EdenMoment.prices 4488 := ⟨Bundle0561.v0,pk4488,check4488⟩

private noncomputable def pk4489 : Packet EdenMoment.prices 4489 Bundle0561.v1 :=
  witness% EdenMoment.prices 4489 Zone561.valid1 Bundle0561.v1
private theorem check4489 : test 4489 Bundle0561.v1 (EdenMoment.prices 4489) pk4489.result = true := by decide +kernel
theorem ok4489 : Done EdenMoment.prices 4489 := ⟨Bundle0561.v1,pk4489,check4489⟩

private noncomputable def pk4490 : Packet EdenMoment.prices 4490 Bundle0561.v2 :=
  witness% EdenMoment.prices 4490 Zone561.valid2 Bundle0561.v2
private theorem check4490 : test 4490 Bundle0561.v2 (EdenMoment.prices 4490) pk4490.result = true := by decide +kernel
theorem ok4490 : Done EdenMoment.prices 4490 := ⟨Bundle0561.v2,pk4490,check4490⟩

private noncomputable def pk4491 : Packet EdenMoment.prices 4491 Bundle0561.v3 :=
  witness% EdenMoment.prices 4491 Zone561.valid3 Bundle0561.v3
private theorem check4491 : test 4491 Bundle0561.v3 (EdenMoment.prices 4491) pk4491.result = true := by decide +kernel
theorem ok4491 : Done EdenMoment.prices 4491 := ⟨Bundle0561.v3,pk4491,check4491⟩
theorem ready : Complete prices 4488 4492 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4488) (EdenMoment.single ok4489)) (EdenMoment.merge (EdenMoment.single ok4490) (EdenMoment.single ok4491)))
end TiltSeg1122
#print axioms TiltSeg1122.ready
