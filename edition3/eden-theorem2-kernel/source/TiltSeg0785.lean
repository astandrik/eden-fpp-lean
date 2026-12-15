import TiltDB
import TiltImport
import Zone0392
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0785

private noncomputable def pk3140 : Packet EdenMoment.prices 3140 Bundle0392.v4 :=
  witness% EdenMoment.prices 3140 Zone392.valid4 Bundle0392.v4
private theorem check3140 : test 3140 Bundle0392.v4 (EdenMoment.prices 3140) pk3140.result = true := by decide +kernel
theorem ok3140 : Done EdenMoment.prices 3140 := ⟨Bundle0392.v4,pk3140,check3140⟩

private noncomputable def pk3141 : Packet EdenMoment.prices 3141 Bundle0392.v5 :=
  witness% EdenMoment.prices 3141 Zone392.valid5 Bundle0392.v5
private theorem check3141 : test 3141 Bundle0392.v5 (EdenMoment.prices 3141) pk3141.result = true := by decide +kernel
theorem ok3141 : Done EdenMoment.prices 3141 := ⟨Bundle0392.v5,pk3141,check3141⟩

private noncomputable def pk3142 : Packet EdenMoment.prices 3142 Bundle0392.v6 :=
  witness% EdenMoment.prices 3142 Zone392.valid6 Bundle0392.v6
private theorem check3142 : test 3142 Bundle0392.v6 (EdenMoment.prices 3142) pk3142.result = true := by decide +kernel
theorem ok3142 : Done EdenMoment.prices 3142 := ⟨Bundle0392.v6,pk3142,check3142⟩

private noncomputable def pk3143 : Packet EdenMoment.prices 3143 Bundle0392.v7 :=
  witness% EdenMoment.prices 3143 Zone392.valid7 Bundle0392.v7
private theorem check3143 : test 3143 Bundle0392.v7 (EdenMoment.prices 3143) pk3143.result = true := by decide +kernel
theorem ok3143 : Done EdenMoment.prices 3143 := ⟨Bundle0392.v7,pk3143,check3143⟩
theorem ready : Complete prices 3140 3144 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3140) (EdenMoment.single ok3141)) (EdenMoment.merge (EdenMoment.single ok3142) (EdenMoment.single ok3143)))
end TiltSeg0785
#print axioms TiltSeg0785.ready
