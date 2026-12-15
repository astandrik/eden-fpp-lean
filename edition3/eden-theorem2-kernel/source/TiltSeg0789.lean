import TiltDB
import TiltImport
import Zone0394
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0789

private noncomputable def pk3156 : Packet EdenMoment.prices 3156 Bundle0394.v4 :=
  witness% EdenMoment.prices 3156 Zone394.valid4 Bundle0394.v4
private theorem check3156 : test 3156 Bundle0394.v4 (EdenMoment.prices 3156) pk3156.result = true := by decide +kernel
theorem ok3156 : Done EdenMoment.prices 3156 := ⟨Bundle0394.v4,pk3156,check3156⟩

private noncomputable def pk3157 : Packet EdenMoment.prices 3157 Bundle0394.v5 :=
  witness% EdenMoment.prices 3157 Zone394.valid5 Bundle0394.v5
private theorem check3157 : test 3157 Bundle0394.v5 (EdenMoment.prices 3157) pk3157.result = true := by decide +kernel
theorem ok3157 : Done EdenMoment.prices 3157 := ⟨Bundle0394.v5,pk3157,check3157⟩

private noncomputable def pk3158 : Packet EdenMoment.prices 3158 Bundle0394.v6 :=
  witness% EdenMoment.prices 3158 Zone394.valid6 Bundle0394.v6
private theorem check3158 : test 3158 Bundle0394.v6 (EdenMoment.prices 3158) pk3158.result = true := by decide +kernel
theorem ok3158 : Done EdenMoment.prices 3158 := ⟨Bundle0394.v6,pk3158,check3158⟩

private noncomputable def pk3159 : Packet EdenMoment.prices 3159 Bundle0394.v7 :=
  witness% EdenMoment.prices 3159 Zone394.valid7 Bundle0394.v7
private theorem check3159 : test 3159 Bundle0394.v7 (EdenMoment.prices 3159) pk3159.result = true := by decide +kernel
theorem ok3159 : Done EdenMoment.prices 3159 := ⟨Bundle0394.v7,pk3159,check3159⟩
theorem ready : Complete prices 3156 3160 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3156) (EdenMoment.single ok3157)) (EdenMoment.merge (EdenMoment.single ok3158) (EdenMoment.single ok3159)))
end TiltSeg0789
#print axioms TiltSeg0789.ready
