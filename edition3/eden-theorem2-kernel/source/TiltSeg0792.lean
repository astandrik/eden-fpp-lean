import TiltDB
import TiltImport
import Zone0396
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0792

private noncomputable def pk3168 : Packet EdenMoment.prices 3168 Bundle0396.v0 :=
  witness% EdenMoment.prices 3168 Zone396.valid0 Bundle0396.v0
private theorem check3168 : test 3168 Bundle0396.v0 (EdenMoment.prices 3168) pk3168.result = true := by decide +kernel
theorem ok3168 : Done EdenMoment.prices 3168 := ⟨Bundle0396.v0,pk3168,check3168⟩

private noncomputable def pk3169 : Packet EdenMoment.prices 3169 Bundle0396.v1 :=
  witness% EdenMoment.prices 3169 Zone396.valid1 Bundle0396.v1
private theorem check3169 : test 3169 Bundle0396.v1 (EdenMoment.prices 3169) pk3169.result = true := by decide +kernel
theorem ok3169 : Done EdenMoment.prices 3169 := ⟨Bundle0396.v1,pk3169,check3169⟩

private noncomputable def pk3170 : Packet EdenMoment.prices 3170 Bundle0396.v2 :=
  witness% EdenMoment.prices 3170 Zone396.valid2 Bundle0396.v2
private theorem check3170 : test 3170 Bundle0396.v2 (EdenMoment.prices 3170) pk3170.result = true := by decide +kernel
theorem ok3170 : Done EdenMoment.prices 3170 := ⟨Bundle0396.v2,pk3170,check3170⟩

private noncomputable def pk3171 : Packet EdenMoment.prices 3171 Bundle0396.v3 :=
  witness% EdenMoment.prices 3171 Zone396.valid3 Bundle0396.v3
private theorem check3171 : test 3171 Bundle0396.v3 (EdenMoment.prices 3171) pk3171.result = true := by decide +kernel
theorem ok3171 : Done EdenMoment.prices 3171 := ⟨Bundle0396.v3,pk3171,check3171⟩
theorem ready : Complete prices 3168 3172 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3168) (EdenMoment.single ok3169)) (EdenMoment.merge (EdenMoment.single ok3170) (EdenMoment.single ok3171)))
end TiltSeg0792
#print axioms TiltSeg0792.ready
