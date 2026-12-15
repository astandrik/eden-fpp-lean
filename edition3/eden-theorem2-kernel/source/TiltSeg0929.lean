import TiltDB
import TiltImport
import Zone0464
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0929

private noncomputable def pk3716 : Packet EdenMoment.prices 3716 Bundle0464.v4 :=
  witness% EdenMoment.prices 3716 Zone464.valid4 Bundle0464.v4
private theorem check3716 : test 3716 Bundle0464.v4 (EdenMoment.prices 3716) pk3716.result = true := by decide +kernel
theorem ok3716 : Done EdenMoment.prices 3716 := ⟨Bundle0464.v4,pk3716,check3716⟩

private noncomputable def pk3717 : Packet EdenMoment.prices 3717 Bundle0464.v5 :=
  witness% EdenMoment.prices 3717 Zone464.valid5 Bundle0464.v5
private theorem check3717 : test 3717 Bundle0464.v5 (EdenMoment.prices 3717) pk3717.result = true := by decide +kernel
theorem ok3717 : Done EdenMoment.prices 3717 := ⟨Bundle0464.v5,pk3717,check3717⟩

private noncomputable def pk3718 : Packet EdenMoment.prices 3718 Bundle0464.v6 :=
  witness% EdenMoment.prices 3718 Zone464.valid6 Bundle0464.v6
private theorem check3718 : test 3718 Bundle0464.v6 (EdenMoment.prices 3718) pk3718.result = true := by decide +kernel
theorem ok3718 : Done EdenMoment.prices 3718 := ⟨Bundle0464.v6,pk3718,check3718⟩

private noncomputable def pk3719 : Packet EdenMoment.prices 3719 Bundle0464.v7 :=
  witness% EdenMoment.prices 3719 Zone464.valid7 Bundle0464.v7
private theorem check3719 : test 3719 Bundle0464.v7 (EdenMoment.prices 3719) pk3719.result = true := by decide +kernel
theorem ok3719 : Done EdenMoment.prices 3719 := ⟨Bundle0464.v7,pk3719,check3719⟩
theorem ready : Complete prices 3716 3720 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3716) (EdenMoment.single ok3717)) (EdenMoment.merge (EdenMoment.single ok3718) (EdenMoment.single ok3719)))
end TiltSeg0929
#print axioms TiltSeg0929.ready
