import TiltDB
import TiltImport
import Zone0384
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0768

private noncomputable def pk3072 : Packet EdenMoment.prices 3072 Bundle0384.v0 :=
  witness% EdenMoment.prices 3072 Zone384.valid0 Bundle0384.v0
private theorem check3072 : test 3072 Bundle0384.v0 (EdenMoment.prices 3072) pk3072.result = true := by decide +kernel
theorem ok3072 : Done EdenMoment.prices 3072 := ⟨Bundle0384.v0,pk3072,check3072⟩

private noncomputable def pk3073 : Packet EdenMoment.prices 3073 Bundle0384.v1 :=
  witness% EdenMoment.prices 3073 Zone384.valid1 Bundle0384.v1
private theorem check3073 : test 3073 Bundle0384.v1 (EdenMoment.prices 3073) pk3073.result = true := by decide +kernel
theorem ok3073 : Done EdenMoment.prices 3073 := ⟨Bundle0384.v1,pk3073,check3073⟩

private noncomputable def pk3074 : Packet EdenMoment.prices 3074 Bundle0384.v2 :=
  witness% EdenMoment.prices 3074 Zone384.valid2 Bundle0384.v2
private theorem check3074 : test 3074 Bundle0384.v2 (EdenMoment.prices 3074) pk3074.result = true := by decide +kernel
theorem ok3074 : Done EdenMoment.prices 3074 := ⟨Bundle0384.v2,pk3074,check3074⟩

private noncomputable def pk3075 : Packet EdenMoment.prices 3075 Bundle0384.v3 :=
  witness% EdenMoment.prices 3075 Zone384.valid3 Bundle0384.v3
private theorem check3075 : test 3075 Bundle0384.v3 (EdenMoment.prices 3075) pk3075.result = true := by decide +kernel
theorem ok3075 : Done EdenMoment.prices 3075 := ⟨Bundle0384.v3,pk3075,check3075⟩
theorem ready : Complete prices 3072 3076 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3072) (EdenMoment.single ok3073)) (EdenMoment.merge (EdenMoment.single ok3074) (EdenMoment.single ok3075)))
end TiltSeg0768
#print axioms TiltSeg0768.ready
