import TiltDB
import TiltImport
import Zone0416
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0832

private noncomputable def pk3328 : Packet EdenMoment.prices 3328 Bundle0416.v0 :=
  witness% EdenMoment.prices 3328 Zone416.valid0 Bundle0416.v0
private theorem check3328 : test 3328 Bundle0416.v0 (EdenMoment.prices 3328) pk3328.result = true := by decide +kernel
theorem ok3328 : Done EdenMoment.prices 3328 := ⟨Bundle0416.v0,pk3328,check3328⟩

private noncomputable def pk3329 : Packet EdenMoment.prices 3329 Bundle0416.v1 :=
  witness% EdenMoment.prices 3329 Zone416.valid1 Bundle0416.v1
private theorem check3329 : test 3329 Bundle0416.v1 (EdenMoment.prices 3329) pk3329.result = true := by decide +kernel
theorem ok3329 : Done EdenMoment.prices 3329 := ⟨Bundle0416.v1,pk3329,check3329⟩

private noncomputable def pk3330 : Packet EdenMoment.prices 3330 Bundle0416.v2 :=
  witness% EdenMoment.prices 3330 Zone416.valid2 Bundle0416.v2
private theorem check3330 : test 3330 Bundle0416.v2 (EdenMoment.prices 3330) pk3330.result = true := by decide +kernel
theorem ok3330 : Done EdenMoment.prices 3330 := ⟨Bundle0416.v2,pk3330,check3330⟩

private noncomputable def pk3331 : Packet EdenMoment.prices 3331 Bundle0416.v3 :=
  witness% EdenMoment.prices 3331 Zone416.valid3 Bundle0416.v3
private theorem check3331 : test 3331 Bundle0416.v3 (EdenMoment.prices 3331) pk3331.result = true := by decide +kernel
theorem ok3331 : Done EdenMoment.prices 3331 := ⟨Bundle0416.v3,pk3331,check3331⟩
theorem ready : Complete prices 3328 3332 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3328) (EdenMoment.single ok3329)) (EdenMoment.merge (EdenMoment.single ok3330) (EdenMoment.single ok3331)))
end TiltSeg0832
#print axioms TiltSeg0832.ready
