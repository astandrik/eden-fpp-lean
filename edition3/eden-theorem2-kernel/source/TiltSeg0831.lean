import TiltDB
import TiltImport
import Zone0415
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0831

private noncomputable def pk3324 : Packet EdenMoment.prices 3324 Bundle0415.v4 :=
  witness% EdenMoment.prices 3324 Zone415.valid4 Bundle0415.v4
private theorem check3324 : test 3324 Bundle0415.v4 (EdenMoment.prices 3324) pk3324.result = true := by decide +kernel
theorem ok3324 : Done EdenMoment.prices 3324 := ⟨Bundle0415.v4,pk3324,check3324⟩

private noncomputable def pk3325 : Packet EdenMoment.prices 3325 Bundle0415.v5 :=
  witness% EdenMoment.prices 3325 Zone415.valid5 Bundle0415.v5
private theorem check3325 : test 3325 Bundle0415.v5 (EdenMoment.prices 3325) pk3325.result = true := by decide +kernel
theorem ok3325 : Done EdenMoment.prices 3325 := ⟨Bundle0415.v5,pk3325,check3325⟩

private noncomputable def pk3326 : Packet EdenMoment.prices 3326 Bundle0415.v6 :=
  witness% EdenMoment.prices 3326 Zone415.valid6 Bundle0415.v6
private theorem check3326 : test 3326 Bundle0415.v6 (EdenMoment.prices 3326) pk3326.result = true := by decide +kernel
theorem ok3326 : Done EdenMoment.prices 3326 := ⟨Bundle0415.v6,pk3326,check3326⟩

private noncomputable def pk3327 : Packet EdenMoment.prices 3327 Bundle0415.v7 :=
  witness% EdenMoment.prices 3327 Zone415.valid7 Bundle0415.v7
private theorem check3327 : test 3327 Bundle0415.v7 (EdenMoment.prices 3327) pk3327.result = true := by decide +kernel
theorem ok3327 : Done EdenMoment.prices 3327 := ⟨Bundle0415.v7,pk3327,check3327⟩
theorem ready : Complete prices 3324 3328 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3324) (EdenMoment.single ok3325)) (EdenMoment.merge (EdenMoment.single ok3326) (EdenMoment.single ok3327)))
end TiltSeg0831
#print axioms TiltSeg0831.ready
