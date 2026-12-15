import TiltDB
import TiltImport
import Zone0456
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0912

private noncomputable def pk3648 : Packet EdenMoment.prices 3648 Bundle0456.v0 :=
  witness% EdenMoment.prices 3648 Zone456.valid0 Bundle0456.v0
private theorem check3648 : test 3648 Bundle0456.v0 (EdenMoment.prices 3648) pk3648.result = true := by decide +kernel
theorem ok3648 : Done EdenMoment.prices 3648 := ⟨Bundle0456.v0,pk3648,check3648⟩

private noncomputable def pk3649 : Packet EdenMoment.prices 3649 Bundle0456.v1 :=
  witness% EdenMoment.prices 3649 Zone456.valid1 Bundle0456.v1
private theorem check3649 : test 3649 Bundle0456.v1 (EdenMoment.prices 3649) pk3649.result = true := by decide +kernel
theorem ok3649 : Done EdenMoment.prices 3649 := ⟨Bundle0456.v1,pk3649,check3649⟩

private noncomputable def pk3650 : Packet EdenMoment.prices 3650 Bundle0456.v2 :=
  witness% EdenMoment.prices 3650 Zone456.valid2 Bundle0456.v2
private theorem check3650 : test 3650 Bundle0456.v2 (EdenMoment.prices 3650) pk3650.result = true := by decide +kernel
theorem ok3650 : Done EdenMoment.prices 3650 := ⟨Bundle0456.v2,pk3650,check3650⟩

private noncomputable def pk3651 : Packet EdenMoment.prices 3651 Bundle0456.v3 :=
  witness% EdenMoment.prices 3651 Zone456.valid3 Bundle0456.v3
private theorem check3651 : test 3651 Bundle0456.v3 (EdenMoment.prices 3651) pk3651.result = true := by decide +kernel
theorem ok3651 : Done EdenMoment.prices 3651 := ⟨Bundle0456.v3,pk3651,check3651⟩
theorem ready : Complete prices 3648 3652 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3648) (EdenMoment.single ok3649)) (EdenMoment.merge (EdenMoment.single ok3650) (EdenMoment.single ok3651)))
end TiltSeg0912
#print axioms TiltSeg0912.ready
