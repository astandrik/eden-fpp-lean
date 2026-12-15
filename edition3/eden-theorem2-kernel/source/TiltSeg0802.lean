import TiltDB
import TiltImport
import Zone0401
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0802

private noncomputable def pk3208 : Packet EdenMoment.prices 3208 Bundle0401.v0 :=
  witness% EdenMoment.prices 3208 Zone401.valid0 Bundle0401.v0
private theorem check3208 : test 3208 Bundle0401.v0 (EdenMoment.prices 3208) pk3208.result = true := by decide +kernel
theorem ok3208 : Done EdenMoment.prices 3208 := ⟨Bundle0401.v0,pk3208,check3208⟩

private noncomputable def pk3209 : Packet EdenMoment.prices 3209 Bundle0401.v1 :=
  witness% EdenMoment.prices 3209 Zone401.valid1 Bundle0401.v1
private theorem check3209 : test 3209 Bundle0401.v1 (EdenMoment.prices 3209) pk3209.result = true := by decide +kernel
theorem ok3209 : Done EdenMoment.prices 3209 := ⟨Bundle0401.v1,pk3209,check3209⟩

private noncomputable def pk3210 : Packet EdenMoment.prices 3210 Bundle0401.v2 :=
  witness% EdenMoment.prices 3210 Zone401.valid2 Bundle0401.v2
private theorem check3210 : test 3210 Bundle0401.v2 (EdenMoment.prices 3210) pk3210.result = true := by decide +kernel
theorem ok3210 : Done EdenMoment.prices 3210 := ⟨Bundle0401.v2,pk3210,check3210⟩

private noncomputable def pk3211 : Packet EdenMoment.prices 3211 Bundle0401.v3 :=
  witness% EdenMoment.prices 3211 Zone401.valid3 Bundle0401.v3
private theorem check3211 : test 3211 Bundle0401.v3 (EdenMoment.prices 3211) pk3211.result = true := by decide +kernel
theorem ok3211 : Done EdenMoment.prices 3211 := ⟨Bundle0401.v3,pk3211,check3211⟩
theorem ready : Complete prices 3208 3212 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3208) (EdenMoment.single ok3209)) (EdenMoment.merge (EdenMoment.single ok3210) (EdenMoment.single ok3211)))
end TiltSeg0802
#print axioms TiltSeg0802.ready
