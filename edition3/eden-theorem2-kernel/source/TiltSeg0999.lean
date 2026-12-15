import TiltDB
import TiltImport
import Zone0499
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0999

private noncomputable def pk3996 : Packet EdenMoment.prices 3996 Bundle0499.v4 :=
  witness% EdenMoment.prices 3996 Zone499.valid4 Bundle0499.v4
private theorem check3996 : test 3996 Bundle0499.v4 (EdenMoment.prices 3996) pk3996.result = true := by decide +kernel
theorem ok3996 : Done EdenMoment.prices 3996 := ⟨Bundle0499.v4,pk3996,check3996⟩

private noncomputable def pk3997 : Packet EdenMoment.prices 3997 Bundle0499.v5 :=
  witness% EdenMoment.prices 3997 Zone499.valid5 Bundle0499.v5
private theorem check3997 : test 3997 Bundle0499.v5 (EdenMoment.prices 3997) pk3997.result = true := by decide +kernel
theorem ok3997 : Done EdenMoment.prices 3997 := ⟨Bundle0499.v5,pk3997,check3997⟩

private noncomputable def pk3998 : Packet EdenMoment.prices 3998 Bundle0499.v6 :=
  witness% EdenMoment.prices 3998 Zone499.valid6 Bundle0499.v6
private theorem check3998 : test 3998 Bundle0499.v6 (EdenMoment.prices 3998) pk3998.result = true := by decide +kernel
theorem ok3998 : Done EdenMoment.prices 3998 := ⟨Bundle0499.v6,pk3998,check3998⟩

private noncomputable def pk3999 : Packet EdenMoment.prices 3999 Bundle0499.v7 :=
  witness% EdenMoment.prices 3999 Zone499.valid7 Bundle0499.v7
private theorem check3999 : test 3999 Bundle0499.v7 (EdenMoment.prices 3999) pk3999.result = true := by decide +kernel
theorem ok3999 : Done EdenMoment.prices 3999 := ⟨Bundle0499.v7,pk3999,check3999⟩
theorem ready : Complete prices 3996 4000 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3996) (EdenMoment.single ok3997)) (EdenMoment.merge (EdenMoment.single ok3998) (EdenMoment.single ok3999)))
end TiltSeg0999
#print axioms TiltSeg0999.ready
