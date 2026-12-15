import TiltDB
import TiltImport
import Zone0341
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0682

private noncomputable def pk2728 : Packet EdenMoment.prices 2728 Bundle0341.v0 :=
  witness% EdenMoment.prices 2728 Zone341.valid0 Bundle0341.v0
private theorem check2728 : test 2728 Bundle0341.v0 (EdenMoment.prices 2728) pk2728.result = true := by decide +kernel
theorem ok2728 : Done EdenMoment.prices 2728 := ⟨Bundle0341.v0,pk2728,check2728⟩

private noncomputable def pk2729 : Packet EdenMoment.prices 2729 Bundle0341.v1 :=
  witness% EdenMoment.prices 2729 Zone341.valid1 Bundle0341.v1
private theorem check2729 : test 2729 Bundle0341.v1 (EdenMoment.prices 2729) pk2729.result = true := by decide +kernel
theorem ok2729 : Done EdenMoment.prices 2729 := ⟨Bundle0341.v1,pk2729,check2729⟩

private noncomputable def pk2730 : Packet EdenMoment.prices 2730 Bundle0341.v2 :=
  witness% EdenMoment.prices 2730 Zone341.valid2 Bundle0341.v2
private theorem check2730 : test 2730 Bundle0341.v2 (EdenMoment.prices 2730) pk2730.result = true := by decide +kernel
theorem ok2730 : Done EdenMoment.prices 2730 := ⟨Bundle0341.v2,pk2730,check2730⟩

private noncomputable def pk2731 : Packet EdenMoment.prices 2731 Bundle0341.v3 :=
  witness% EdenMoment.prices 2731 Zone341.valid3 Bundle0341.v3
private theorem check2731 : test 2731 Bundle0341.v3 (EdenMoment.prices 2731) pk2731.result = true := by decide +kernel
theorem ok2731 : Done EdenMoment.prices 2731 := ⟨Bundle0341.v3,pk2731,check2731⟩
theorem ready : Complete prices 2728 2732 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2728) (EdenMoment.single ok2729)) (EdenMoment.merge (EdenMoment.single ok2730) (EdenMoment.single ok2731)))
end TiltSeg0682
#print axioms TiltSeg0682.ready
