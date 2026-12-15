import TiltDB
import TiltImport
import Zone0487
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0975

private noncomputable def pk3900 : Packet EdenMoment.prices 3900 Bundle0487.v4 :=
  witness% EdenMoment.prices 3900 Zone487.valid4 Bundle0487.v4
private theorem check3900 : test 3900 Bundle0487.v4 (EdenMoment.prices 3900) pk3900.result = true := by decide +kernel
theorem ok3900 : Done EdenMoment.prices 3900 := ⟨Bundle0487.v4,pk3900,check3900⟩

private noncomputable def pk3901 : Packet EdenMoment.prices 3901 Bundle0487.v5 :=
  witness% EdenMoment.prices 3901 Zone487.valid5 Bundle0487.v5
private theorem check3901 : test 3901 Bundle0487.v5 (EdenMoment.prices 3901) pk3901.result = true := by decide +kernel
theorem ok3901 : Done EdenMoment.prices 3901 := ⟨Bundle0487.v5,pk3901,check3901⟩

private noncomputable def pk3902 : Packet EdenMoment.prices 3902 Bundle0487.v6 :=
  witness% EdenMoment.prices 3902 Zone487.valid6 Bundle0487.v6
private theorem check3902 : test 3902 Bundle0487.v6 (EdenMoment.prices 3902) pk3902.result = true := by decide +kernel
theorem ok3902 : Done EdenMoment.prices 3902 := ⟨Bundle0487.v6,pk3902,check3902⟩

private noncomputable def pk3903 : Packet EdenMoment.prices 3903 Bundle0487.v7 :=
  witness% EdenMoment.prices 3903 Zone487.valid7 Bundle0487.v7
private theorem check3903 : test 3903 Bundle0487.v7 (EdenMoment.prices 3903) pk3903.result = true := by decide +kernel
theorem ok3903 : Done EdenMoment.prices 3903 := ⟨Bundle0487.v7,pk3903,check3903⟩
theorem ready : Complete prices 3900 3904 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3900) (EdenMoment.single ok3901)) (EdenMoment.merge (EdenMoment.single ok3902) (EdenMoment.single ok3903)))
end TiltSeg0975
#print axioms TiltSeg0975.ready
