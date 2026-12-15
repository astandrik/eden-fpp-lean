import TiltDB
import TiltImport
import Zone0490
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0980

private noncomputable def pk3920 : Packet EdenMoment.prices 3920 Bundle0490.v0 :=
  witness% EdenMoment.prices 3920 Zone490.valid0 Bundle0490.v0
private theorem check3920 : test 3920 Bundle0490.v0 (EdenMoment.prices 3920) pk3920.result = true := by decide +kernel
theorem ok3920 : Done EdenMoment.prices 3920 := ⟨Bundle0490.v0,pk3920,check3920⟩

private noncomputable def pk3921 : Packet EdenMoment.prices 3921 Bundle0490.v1 :=
  witness% EdenMoment.prices 3921 Zone490.valid1 Bundle0490.v1
private theorem check3921 : test 3921 Bundle0490.v1 (EdenMoment.prices 3921) pk3921.result = true := by decide +kernel
theorem ok3921 : Done EdenMoment.prices 3921 := ⟨Bundle0490.v1,pk3921,check3921⟩

private noncomputable def pk3922 : Packet EdenMoment.prices 3922 Bundle0490.v2 :=
  witness% EdenMoment.prices 3922 Zone490.valid2 Bundle0490.v2
private theorem check3922 : test 3922 Bundle0490.v2 (EdenMoment.prices 3922) pk3922.result = true := by decide +kernel
theorem ok3922 : Done EdenMoment.prices 3922 := ⟨Bundle0490.v2,pk3922,check3922⟩

private noncomputable def pk3923 : Packet EdenMoment.prices 3923 Bundle0490.v3 :=
  witness% EdenMoment.prices 3923 Zone490.valid3 Bundle0490.v3
private theorem check3923 : test 3923 Bundle0490.v3 (EdenMoment.prices 3923) pk3923.result = true := by decide +kernel
theorem ok3923 : Done EdenMoment.prices 3923 := ⟨Bundle0490.v3,pk3923,check3923⟩
theorem ready : Complete prices 3920 3924 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3920) (EdenMoment.single ok3921)) (EdenMoment.merge (EdenMoment.single ok3922) (EdenMoment.single ok3923)))
end TiltSeg0980
#print axioms TiltSeg0980.ready
