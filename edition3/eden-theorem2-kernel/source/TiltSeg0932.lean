import TiltDB
import TiltImport
import Zone0466
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0932

private noncomputable def pk3728 : Packet EdenMoment.prices 3728 Bundle0466.v0 :=
  witness% EdenMoment.prices 3728 Zone466.valid0 Bundle0466.v0
private theorem check3728 : test 3728 Bundle0466.v0 (EdenMoment.prices 3728) pk3728.result = true := by decide +kernel
theorem ok3728 : Done EdenMoment.prices 3728 := ⟨Bundle0466.v0,pk3728,check3728⟩

private noncomputable def pk3729 : Packet EdenMoment.prices 3729 Bundle0466.v1 :=
  witness% EdenMoment.prices 3729 Zone466.valid1 Bundle0466.v1
private theorem check3729 : test 3729 Bundle0466.v1 (EdenMoment.prices 3729) pk3729.result = true := by decide +kernel
theorem ok3729 : Done EdenMoment.prices 3729 := ⟨Bundle0466.v1,pk3729,check3729⟩

private noncomputable def pk3730 : Packet EdenMoment.prices 3730 Bundle0466.v2 :=
  witness% EdenMoment.prices 3730 Zone466.valid2 Bundle0466.v2
private theorem check3730 : test 3730 Bundle0466.v2 (EdenMoment.prices 3730) pk3730.result = true := by decide +kernel
theorem ok3730 : Done EdenMoment.prices 3730 := ⟨Bundle0466.v2,pk3730,check3730⟩

private noncomputable def pk3731 : Packet EdenMoment.prices 3731 Bundle0466.v3 :=
  witness% EdenMoment.prices 3731 Zone466.valid3 Bundle0466.v3
private theorem check3731 : test 3731 Bundle0466.v3 (EdenMoment.prices 3731) pk3731.result = true := by decide +kernel
theorem ok3731 : Done EdenMoment.prices 3731 := ⟨Bundle0466.v3,pk3731,check3731⟩
theorem ready : Complete prices 3728 3732 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3728) (EdenMoment.single ok3729)) (EdenMoment.merge (EdenMoment.single ok3730) (EdenMoment.single ok3731)))
end TiltSeg0932
#print axioms TiltSeg0932.ready
