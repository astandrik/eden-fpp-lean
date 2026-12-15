import TiltDB
import TiltImport
import Zone0404
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0809

private noncomputable def pk3236 : Packet EdenMoment.prices 3236 Bundle0404.v4 :=
  witness% EdenMoment.prices 3236 Zone404.valid4 Bundle0404.v4
private theorem check3236 : test 3236 Bundle0404.v4 (EdenMoment.prices 3236) pk3236.result = true := by decide +kernel
theorem ok3236 : Done EdenMoment.prices 3236 := ⟨Bundle0404.v4,pk3236,check3236⟩

private noncomputable def pk3237 : Packet EdenMoment.prices 3237 Bundle0404.v5 :=
  witness% EdenMoment.prices 3237 Zone404.valid5 Bundle0404.v5
private theorem check3237 : test 3237 Bundle0404.v5 (EdenMoment.prices 3237) pk3237.result = true := by decide +kernel
theorem ok3237 : Done EdenMoment.prices 3237 := ⟨Bundle0404.v5,pk3237,check3237⟩

private noncomputable def pk3238 : Packet EdenMoment.prices 3238 Bundle0404.v6 :=
  witness% EdenMoment.prices 3238 Zone404.valid6 Bundle0404.v6
private theorem check3238 : test 3238 Bundle0404.v6 (EdenMoment.prices 3238) pk3238.result = true := by decide +kernel
theorem ok3238 : Done EdenMoment.prices 3238 := ⟨Bundle0404.v6,pk3238,check3238⟩

private noncomputable def pk3239 : Packet EdenMoment.prices 3239 Bundle0404.v7 :=
  witness% EdenMoment.prices 3239 Zone404.valid7 Bundle0404.v7
private theorem check3239 : test 3239 Bundle0404.v7 (EdenMoment.prices 3239) pk3239.result = true := by decide +kernel
theorem ok3239 : Done EdenMoment.prices 3239 := ⟨Bundle0404.v7,pk3239,check3239⟩
theorem ready : Complete prices 3236 3240 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3236) (EdenMoment.single ok3237)) (EdenMoment.merge (EdenMoment.single ok3238) (EdenMoment.single ok3239)))
end TiltSeg0809
#print axioms TiltSeg0809.ready
