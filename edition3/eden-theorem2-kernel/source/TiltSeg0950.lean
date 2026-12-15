import TiltDB
import TiltImport
import Zone0475
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0950

private noncomputable def pk3800 : Packet EdenMoment.prices 3800 Bundle0475.v0 :=
  witness% EdenMoment.prices 3800 Zone475.valid0 Bundle0475.v0
private theorem check3800 : test 3800 Bundle0475.v0 (EdenMoment.prices 3800) pk3800.result = true := by decide +kernel
theorem ok3800 : Done EdenMoment.prices 3800 := ⟨Bundle0475.v0,pk3800,check3800⟩

private noncomputable def pk3801 : Packet EdenMoment.prices 3801 Bundle0475.v1 :=
  witness% EdenMoment.prices 3801 Zone475.valid1 Bundle0475.v1
private theorem check3801 : test 3801 Bundle0475.v1 (EdenMoment.prices 3801) pk3801.result = true := by decide +kernel
theorem ok3801 : Done EdenMoment.prices 3801 := ⟨Bundle0475.v1,pk3801,check3801⟩

private noncomputable def pk3802 : Packet EdenMoment.prices 3802 Bundle0475.v2 :=
  witness% EdenMoment.prices 3802 Zone475.valid2 Bundle0475.v2
private theorem check3802 : test 3802 Bundle0475.v2 (EdenMoment.prices 3802) pk3802.result = true := by decide +kernel
theorem ok3802 : Done EdenMoment.prices 3802 := ⟨Bundle0475.v2,pk3802,check3802⟩

private noncomputable def pk3803 : Packet EdenMoment.prices 3803 Bundle0475.v3 :=
  witness% EdenMoment.prices 3803 Zone475.valid3 Bundle0475.v3
private theorem check3803 : test 3803 Bundle0475.v3 (EdenMoment.prices 3803) pk3803.result = true := by decide +kernel
theorem ok3803 : Done EdenMoment.prices 3803 := ⟨Bundle0475.v3,pk3803,check3803⟩
theorem ready : Complete prices 3800 3804 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3800) (EdenMoment.single ok3801)) (EdenMoment.merge (EdenMoment.single ok3802) (EdenMoment.single ok3803)))
end TiltSeg0950
#print axioms TiltSeg0950.ready
