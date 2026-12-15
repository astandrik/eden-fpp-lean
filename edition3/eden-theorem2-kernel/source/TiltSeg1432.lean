import TiltDB
import TiltImport
import Zone0716
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1432

private noncomputable def pk5728 : Packet EdenMoment.prices 5728 Bundle0716.v0 :=
  witness% EdenMoment.prices 5728 Zone716.valid0 Bundle0716.v0
private theorem check5728 : test 5728 Bundle0716.v0 (EdenMoment.prices 5728) pk5728.result = true := by decide +kernel
theorem ok5728 : Done EdenMoment.prices 5728 := ⟨Bundle0716.v0,pk5728,check5728⟩

private noncomputable def pk5729 : Packet EdenMoment.prices 5729 Bundle0716.v1 :=
  witness% EdenMoment.prices 5729 Zone716.valid1 Bundle0716.v1
private theorem check5729 : test 5729 Bundle0716.v1 (EdenMoment.prices 5729) pk5729.result = true := by decide +kernel
theorem ok5729 : Done EdenMoment.prices 5729 := ⟨Bundle0716.v1,pk5729,check5729⟩

private noncomputable def pk5730 : Packet EdenMoment.prices 5730 Bundle0716.v2 :=
  witness% EdenMoment.prices 5730 Zone716.valid2 Bundle0716.v2
private theorem check5730 : test 5730 Bundle0716.v2 (EdenMoment.prices 5730) pk5730.result = true := by decide +kernel
theorem ok5730 : Done EdenMoment.prices 5730 := ⟨Bundle0716.v2,pk5730,check5730⟩

private noncomputable def pk5731 : Packet EdenMoment.prices 5731 Bundle0716.v3 :=
  witness% EdenMoment.prices 5731 Zone716.valid3 Bundle0716.v3
private theorem check5731 : test 5731 Bundle0716.v3 (EdenMoment.prices 5731) pk5731.result = true := by decide +kernel
theorem ok5731 : Done EdenMoment.prices 5731 := ⟨Bundle0716.v3,pk5731,check5731⟩
theorem ready : Complete prices 5728 5732 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5728) (EdenMoment.single ok5729)) (EdenMoment.merge (EdenMoment.single ok5730) (EdenMoment.single ok5731)))
end TiltSeg1432
#print axioms TiltSeg1432.ready
